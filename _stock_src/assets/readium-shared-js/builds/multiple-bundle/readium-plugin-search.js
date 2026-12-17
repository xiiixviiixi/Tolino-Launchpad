define('readium_plugin_search/main',['readium_shared_js/globals', 'readium_js_plugins', 'jquery'], function (Globals, Plugins, $) {
    "use strict";
    Plugins.register("search", function (api) {
        var self = this;
        var TEST_MIME_TYPE = "text/html";// TODO: remove

        // api.reader.package() and api.reader.spine() are valid only after event ReadiumSDK.Events.CONTENT_DOCUMENT_LOADED has been received.
        api.reader.on(ReadiumSDK.Events.CONTENT_DOCUMENT_LOADED, function ($iframe, spineItem) {
            Globals.logEvent("CONTENT_DOCUMENT_LOADED", "ON", "plugins/search/main.js [ " + spineItem.href + " ]");
        });

        /**
         * @ngdoc method
         * @name services.contentProvider#getEPubInfo
         * @description
         * Returns an object w/ properties "manifest, "metadata", "spine", and "toc".
         * "spine" is an array of parsed spine items as defined in the package document,
         * a spine item contains the resolved manifest data - incliuding property
         * "href" referencing the file within the ePub document, e.g.:
         * {
         * 	href: "OEBPS/cover.html",
         * 	idref: "RHcover",
         * 	linear: true,
         * 	properties: null
         * }
         *
         * @returns {Object} Meta data object parsed from the ePub's package OPF
         */
        function getEPubInfo() {
            var spineItems = api.reader.spine().items;

            return { "spine": spineItems, "manifest": undefined, "metadata": undefined, "toc": undefined };
        }

        function extractFileContentFromArchive(spineItem) {
            var promise = new Promise(function(resolve, reject) {

                var relativeToPackagePath = api.reader.package().resolveRelativeUrl(spineItem.href);
                console.debug('[search] sequence "' + spineItem.idref + '" extractFileContentFromArchive fetching: ' + relativeToPackagePath);

                $.ajax({
                    // encoding: "UTF-8",
                    // mimeType: "text/plain; charset=UTF-8",
                    // beforeSend: function( xhr ) {
                    //     xhr.overrideMimeType("text/plain; charset=UTF-8");
                    // },
                    isLocal: false,
                    url: relativeToPackagePath,
                    dataType: 'text', //https://api.jquery.com/jQuery.ajax/
                    async: true,
                    success: function (result) {
                        resolve({
                            extractedContent: result,
                            spineItem: spineItem
                        });
                    },
                    error: function (xhr, status, errorThrown) {
                        reject(new Error(errorThrown));
                    }
                });
            });
            return promise;
        }

        /**
         * @ngdoc method
         * @name services.contentProvider#getRawSection
         * @description
         * Returns the raw, decrypted and (unprocessed) parsed content from file @sectionName
         *
         * @param {String} sectionName File name of the section
         * @returns {Promise} Promise resolved with the sections file content, parsed as #document
         */
        function getRawSection(spineItem) {
            // unzip the file @sectionName from the ePub archive asynchronously, then ...
            return extractFileContentFromArchive(spineItem).then(function(result) {
                return {
                    parsedContent: getFileContentAsDOM(spineItem.media_type, result.extractedContent),
                    spineItem: spineItem
                };
            }, null);
        }


        // -----------------------------------------------------------------------
        // getFileContentAsDOM (Bestandteil von Service "ArchiveEntry")
        // wird von "getDecryptedContent" aufgerufen
        // -----------------------------------------------------------------------

        /**
         * @ngdoc method
         * @name services:ArchiveEntry#getFileContentAsDOM
         * @description
         * Returns the file content as a parsed DOM element
         *
         * @param {String} [mimeType="text/xml"] MIME type used to parse the file content, "text/xml", "text/html" or "application/xhtml+xml"
         * @param {String} content Decrypted plain file content
         * @returns {Document} The file's content as a Document according to @mimeType, e.g. XMLDocument for "text/xml"
         */
        function getFileContentAsDOM(mimeType, content) {
            var parser = new DOMParser();
            try {
                return parser.parseFromString(content, mimeType || "text/xml");
            }
            catch (ex) {
                console.log("Parser Error in \"getFileContentAsDOM\":", ex.message);
                return null;
            }
        }
        // -----------------------------------------------------------------------
        // Auszug der relevanten Methoden aus dem Service "fullTextSearch"
        // -----------------------------------------------------------------------

        var _searchExpr; // compiled regular expression, created in performSearch, used in searchInSection
        var _uuid; // used to match javascript search callbacks to java threads
        var _firstVisibleCfi;

        this.start = function (searchTerm, uuid) {

            _uuid = uuid;
            _firstVisibleCfi = JSON.parse(api.reader.getFirstVisibleCfi());

            console.debug('[search] started. Searching for "' + searchTerm  + '" with uuid "' + uuid + '" on idref "' + _firstVisibleCfi.idref + '".');

            performSearch(searchTerm).then(function(results) {
                var callback = window.LauncherUI;
                var json = JSON.stringify(results);
                if (callback) {
                    console.debug("[search] finished. Search results:");
                    console.debug(json);
                    callback.onSearchFinished(_uuid, json);
                }
                else {
                    console.warn("[search] finished, but callback undefined. Search results:");
                    console.warn(json);
                }
            });
        };
        /**
         * @ngdoc method
         * @name services:fullTextSearch#performSearch
         * @description
         * Performs a search for the provided search term
         *
         * @param {String} searchTerm The term to search for
         * @returns {Promise} Promise to collect all search results
         */
        function performSearch(searchTerm) {
            // Sanitize search term
            searchTerm = searchTerm.replace(/[-*+?.()[\]{}\\^$|#]/g, '\\$&');
            _searchExpr = new RegExp(searchTerm, 'gi');

            var spineItems = getEPubInfo().spine || [];
            var reorderedSpineItems = getReorderedSpineItems(spineItems, _firstVisibleCfi);
            return reorderedSpineItems.reduce(function(sequence, spineItem) {
                return sequence.then(function() {
                    return getRawSection(spineItem)
                        .then(searchInSection)
                        .then(function(searchResult) {
                            console.debug('[search] sequence "' + searchResult.spineItem.idref + '" searchInSection finished with ' + searchResult.matches.length + ' results.');

                            return searchResult.matches;
                        });
                }).then(function(results) {
                    // concatenate all results after all promises have been resolved,
                    // concat.apply flattens the nested array of results:
                    var result = Array.prototype.concat.apply([], results);
                    console.debug('[search] sequence "' + spineItem.idref + '" finished with ' + result.length + ' results.');

                    // perform callback only if there is visible progress to report
                    if (result.length > 0) {
                        var callback = window.LauncherUI;
                        var json = JSON.stringify(results);
                        if (callback) {
                            callback.onSearchProgress(_uuid, json);
                        }
                        else {
                            console.warn('[search] sequence "' + spineItem.idref + '" finished, but callback undefined. Search results:');
                            console.warn(json);
                        }
                    }
                    return Promise.resolve(result);
                });
            }, Promise.resolve()).then(function(results) {
                return results;
            });
        }

        function getReorderedSpineItems(spineItems, firstVisibleCfi) {

            // get current spine item index, unfortunately, Array.protype.findIndex() is not supported by Chromium 33
            var currentSpineItemIndex = 0;
            while (spineItems[currentSpineItemIndex].idref !== firstVisibleCfi.idref ) {
                currentSpineItemIndex++;
            }
            // reorder spine items based on current spine item index
            var reorderedSpineItems = [];
            if (currentSpineItemIndex === 0) {
                reorderedSpineItems = spineItems.slice();
            }
            else {
                var front = spineItems.slice(0, currentSpineItemIndex);
                var back = spineItems.slice(currentSpineItemIndex);
                reorderedSpineItems = back.concat(front);
            }

            // just log what we did
            var reduceToString = function(string, spineItem) {
                    return string + ' ' + spineItem.idref;
            };
            console.debug(spineItems.reduce(reduceToString, '[search] spineItems:'));
            console.debug(reorderedSpineItems.reduce(reduceToString, '[search] reorderedSpineItems:'));

            return reorderedSpineItems;
        }

        /**
         * @ngdoc method
         * @name services:fullTextSearch#searchInSection
         * @description
         * Searches the provided content for the expression being set in @performSearch
         *
         * @param {Object} content The content to search within
         * @returns {Promise} Promise to return a list of search results
         */
        function searchInSection(content) {
            var parsedContent = content.parsedContent;
            var docElement    = parsedContent && parsedContent.documentElement;
            var bodyElement   = docElement && docElement.querySelector('body');
            var textContent   = bodyElement.textContent;
            var RMSDKPrefix   = content.spineItem.href + '#point(/1/' + getNodeIndex(bodyElement);
            var match;
            var matches = [];

            while ((match = _searchExpr.exec(textContent)) !== null) {
                matches.push({
                    'start': RMSDKPrefix + getXPointForOffset(bodyElement, match.index) + ')',
                    'stop' : RMSDKPrefix + getXPointForOffset(bodyElement, _searchExpr.lastIndex) + ')'
                });
            }

            return Promise.resolve({ matches: matches, spineItem: content.spineItem });
        }

        /**
         * @ngdoc method
         * @name services:fullTextSearch#getNodeIndex
         * @description
         * Get the position index of the given @node according to it's parent,
         * i.e. @node is the n-th child node
         *
         * @param {Node} node The node to get the index for
         * @returns {Integer} The node's position index
         */
        function getNodeIndex(node) {
            for (var idx = 0; node; idx++) {
                node = node.previousSibling;
            }
            return idx;
        }


        /**
        * This search algorithm works with RMSDK positions. To be consitent we have to correct the character offset to get a
        * valid RMSDK position. That means we have to look at the text if there are some special characters and add +1/+2 to
        * the offset. 
        *
        * Here we do not have a endOffset because a range is represented with two positions (RMSDK).
        * A single CFI can contain a range.
        *
        * @param {String} text - The text of the corresponding element where the text is located
        * @param {Integer} startOffset - character offset (CFI)
        *
        */
        function correctOffset(text, startOffset) {
            var oldStartOffset = startOffset;
            for (var i = 0; i < oldStartOffset; i++) {
                startOffset += caretCharacterLengthOffset(text.charCodeAt(i));
            }
            return startOffset;
        }


        /**
        * @author tolino
        **/
        function caretCharacterLengthOffset(charCode) {
            // todo? 0x10000
            if      (charCode >= 0x800) return 2;
            else if (charCode >=  0x80) return 1;
            else                        return 0;
        }


        /**
         * @ngdoc method
         * @name services:fullTextSearch#getXPointForOffset
         * @description
         * Returns the XPoint(RMSDK child sequence + offset) for @textOffset,
         * steps recursively down the node hierarchy until a text node is reached
         *
         * @param {Node} parentNode Current root node for the given @textOffset
         * @param {Integer} textOffset Number of preceding chars in @parentNode's textContent
         * @returns {String} XPoint for @parentNode and @textOffset as part of a RMSDK position, e.g. "1/4/20:15"
         */
        function getXPointForOffset(parentNode, textOffset) {
            var node = parentNode && parentNode.firstChild;

            // Check if we have a node to work with
            if (!node) {
                // If there is no child node, parentNode is usually a text node
                
                //This textOffset is character based (CFI) but in fact we are building a RMSDK position here, therefore we
                //have to correct this offset - take care of special characters
                textOffset = correctOffset(parentNode.textContent,textOffset);
                return ':' + textOffset;     
            }

            // Iterate over all child nodes of parentNode until textOffset fits
            // into the text of the current child node
            for (var posIndex = 1; node; posIndex++) {
                var nodeType = node.nodeType;
                if (nodeType === Node.ELEMENT_NODE || nodeType === Node.TEXT_NODE) {
                    var textLength = node.textContent ? node.textContent.length : 0;
                    if (textLength > textOffset) {
                        break;
                    }
                    textOffset -= textLength;
                }
                node = node.nextSibling;
            }

            // Current node contains the position given by textOffset, use posIndex
            // for the child sequence and descend recursively down the DOM hierarchy
            return '/' + posIndex + getXPointForOffset(node, textOffset);
        }
    });
});

define('readium_plugin_search', ['readium_plugin_search/main'], function (main) { return main; });


define("readium-plugin-search", function(){});

require(["readium_plugin_search"]);

//# sourceMappingURL=readium-plugin-search.js.map