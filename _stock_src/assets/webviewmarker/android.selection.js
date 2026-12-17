// Namespace
var android = {};
android.selection = {};

android.selection.selectionStartRange = null;
android.selection.selectionEndRange = null;

/** The last point touched by the user. { 'x': xPoint, 'y': yPoint } */
android.selection.lastTouchPoint = null;

android.selection.offsetX=-1;
android.selection.offsetY=-1;


/**
 * Starts the touch and saves the given x and y coordinates as last touch point
 */
android.selection.startTouch = function(x, y) {
console.log("startTouch("+x+", "+y);
//console.log("startTouch "+.document.body.getBoundingClientRect());
    android.selection.lastTouchPoint = {'x': x, 'y': y};
};

/**
 *  Checks to see if there is a selection.
 *
 *  @return boolean
 */
android.selection.hasSelection = function() {
    return window.getSelection().toString().length > 0;
};

/**
 *  Clears the current selection.
 */
android.selection.clearSelection = function() {
console.log("clearSelection(");
    try {
        // if current selection clear it.
        var sel = window.getSelection();
        sel.removeAllRanges();
    }
    catch (e) {
        window.TextSelection.jsError(e);
    }
};

/**
 *  Handles the long touch action by selecting the last touched element.
 */
android.selection.longTouch = function() {
console.log("longTouch()");
    try {
console.log("longTouch() 2");
        android.selection.clearSelection();
console.log("longTouch() 3");
//        var sel = window.getSelection();

var sel;
if (window.getSelection) {
console.log("longTouch() 3.1");
  sel = window.getSelection();
} else if (document.getSelection) {
console.log("longTouch() 3.2");
  sel = document.getSelection();
} else if (document.selection) {
console.log("longTouch() 3.3");
  sel = document.selection;//.createRange().text;
} else if (document.activeElement.contentWindow) {
  var win = document.activeElement.contentWindow;
  if (win.getSelection) {
console.log("longTouch() 3.4");
    sel = win.getSelection();
  } else if (win.document.selection) {
console.log("longTouch() 3.5");
    sel = win.document.selection;//.createRange().text;
  }
};

console.log("longTouch() 4 sel="+sel);
        var range = document.caretRangeFromPoint(android.selection.lastTouchPoint.x, android.selection.lastTouchPoint.y);
console.log("longTouch() 5 android.selection.lastTouchPoint.x="+android.selection.lastTouchPoint.x+"; .y="+android.selection.lastTouchPoint.y);
        range.expand("word");
console.log("longTouch() 6");
        var text = range.toString();
console.log("longTouch() 7 text="+text);
        if (text.length == 1) {
            var baseKind = jpntext.kind(text);
            if (baseKind != jpntext.KIND['ascii']) {
                try {
                    do {
                        range.setEnd(range.endContainer, range.endOffset + 1);
                        text = range.toString();
                        var kind = jpntext.kind(text);
                    } while (baseKind == kind);
                    range.setEnd(range.endContainer, range.endOffset - 1);
                }
                catch (e) {
console.log("e="+e);
                }
                try {
                    do {
                        range.setStart(range.startContainer, range.startOffset - 1);
                        text = range.toString();
                        var kind = jpntext.kind(text);
                    } while (baseKind == kind);
                    range.setStart(range.startContainer, range.startOffset + 1);
                }
                catch (e) {
console.log("e="+e);
                }
            }
        }
        if (text.length > 0) {
            sel.addRange(range);
console.log("longTouch() 8");
            android.selection.saveSelectionStart();
console.log("longTouch() 9");
            android.selection.saveSelectionEnd();
console.log("longTouch() 10");
            android.selection.selectionChanged(true);
        }
     }
     catch (err) {
console.log("longTouch() err="+err);
//        window.TextSelection.jsError(err);
     }
};

/**
 * Tells the app to show the context menu.
 */
android.selection.selectionChanged = function(isReallyChanged) {
console.log("selectionChanged("+isReallyChanged);
    try {
        var sel = window.getSelection();
        if (!sel) {
            return;
        }
        var range = sel.getRangeAt(0);

        // Add spans to the selection to get page offsets
        var selectionStart = $("<span id=\"selectionStart\">&#xfeff;</span>");
        var selectionEnd = $("<span id=\"selectionEnd\"></span>");

        var startRange = document.createRange();
        startRange.setStart(range.startContainer, range.startOffset);
        startRange.insertNode(selectionStart[0]);

        var endRange = document.createRange();
        endRange.setStart(range.endContainer, range.endOffset);
        endRange.insertNode(selectionEnd[0]);

        //get offset for correct rangyRange
        var element = range.startContainer.parentElement;
        var offset = android.selection.getCaretCharacterOffsetWithin(element);

        var handleBounds = "{'left': " + (selectionStart.offset().left) + ", ";
        handleBounds += "'top': " + (selectionStart.offset().top + selectionStart.height()) + ", ";
        handleBounds += "'right': " + (selectionEnd.offset().left) + ", ";
        handleBounds += "'bottom': " + (selectionEnd.offset().top + selectionEnd.height()) + "}";

        // Pull the spans
        selectionStart.remove();
        selectionEnd.remove();


        //range.startContainer.normalize();
        //range.endContainer.normalize();
try {
console.log("document.normalize()");
document.normalize();
} catch (e) {
console.error("e="+e);
}

        // Reset range
        sel.removeAllRanges();
        sel.addRange(range);
        
        // Rangy
        var rangyRange = android.selection.getRange();
console.log("selectionChanged() 0.1");

        // Text to send to the selection
        var text = window.getSelection().toString();
console.log("selectionChanged() 0.2");

        var countSelectedText = android.selection.getCountOfSpecialCharacters(text);

        //offset = new start!
        //newEnd = offset + text.length + countSelectedText
        // optimize rangyRange for CFI/RMSDK
        var splittedRangyRange = rangyRange.split(",");

        //start
        var beginingColon = splittedRangyRange[0].indexOf(":");
        splittedRangyRange[0] = splittedRangyRange[0].substring(0, beginingColon);
        splittedRangyRange[0] = splittedRangyRange[0] + ":" + offset;

        //end
        beginingColon = splittedRangyRange[1].indexOf(":");
        splittedRangyRange[1] = splittedRangyRange[1].substring(0, beginingColon);
        splittedRangyRange[1] = splittedRangyRange[1] + ":" + (offset + text.length + countSelectedText);

        //new rangyRange
        rangyRange = splittedRangyRange[0] + "," + splittedRangyRange[1];

        // Set the content width
        window.TextSelection.setContentWidth(document.body.clientWidth);
console.log("selectionChanged() 1");

        // Tell the interface that the selection changed
        window.TextSelection.selectionChanged(rangyRange, text.replace(/­/g /* &shy; from Hyphenator.js */, ""), handleBounds, isReallyChanged, android.selection.offsetX, android.selection.offsetY);
console.log("selectionChanged() 1.1");
    }
    catch (e) {
console.log("e="+e);
console.log("e.toString()="+e.toString());
console.log("window.TextSelection="+window.TextSelection);
        window.TextSelection.jsError(e.toString());
    }
};

/**
* Get the character offset to the element (e.g. parentElement <p> instead of <spine> Element)
* This function is needed to get the correct position for the conversion to CFI/RMSDK position
*
* @param element
*
* @return caretOffset
**/
android.selection.getCaretCharacterOffsetWithin = function(element) {
    var caretOffset = 0;
    var doc = element.ownerDocument || element.document;
    var win = doc.defaultView || doc.parentWindow;
    var sel;
    if (typeof win.getSelection != "undefined") {
        sel = win.getSelection();
        if (sel.rangeCount > 0) {
            var range = win.getSelection().getRangeAt(0);
            var preCaretRange = range.cloneRange();
            preCaretRange.selectNodeContents(element);
            preCaretRange.setEnd(range.endContainer, range.endOffset);
            var count = android.selection.getCountOfSpecialCharacters(preCaretRange.toString());
            caretOffset = preCaretRange.toString().length + count;
        }
    } else if ( (sel = doc.selection) && sel.type != "Control") {
        var textRange = sel.createRange();
        var preCaretTextRange = doc.body.createTextRange();
        preCaretTextRange.moveToElementText(element);
        preCaretTextRange.setEndPoint("EndToEnd", textRange);
        var count = android.selection.getCountOfSpecialCharacters(preCaretTextRange.text);
        caretOffset = preCaretTextRange.text.length + count;
    }
    return caretOffset;
}

/**
* Function which counts char length differences between Readium and RMSDK
*
* @param String
*
* @return int (already correct calculated to RMSDK)
**/
//TODO: add conversion for UTF-16 (Readium) to UTF-8 (RMSDK) and if needed here vice versa
android.selection.getCountOfSpecialCharacters = function(textToProve) {
    var ret=0;
    for (i = 0; i < textToProve.length; i++) {
        if (textToProve.charCodeAt(i) ==  0xAD /* soft hyphen from Hyphenator.js */) {
            ret--;
        } else {
            // todo? 0x10000
            if        (textToProve.charCodeAt(i) >= 0x800) {
                ret+=2;
            } else if (textToProve.charCodeAt(i) >=  0x80) {
                ret++;
            }
        }
    }
//    console.log("android.selection.getCountOfSpecialCharacters: ret=" + ret);
    return ret;
}

android.selection.getRange = function() {
    var serializedRangeSelected = rangy.serializeSelection();
    var serializerModule = rangy.modules.Serializer;
    if (serializedRangeSelected != '') {
        if (rangy.supported && serializerModule && serializerModule.supported) {
            var beginingCurly = serializedRangeSelected.indexOf("{");
            serializedRangeSelected = serializedRangeSelected.substring(0, beginingCurly);
            return serializedRangeSelected;
        }
    }
}

/**
 * Returns the last touch point as a readable string.
 */
android.selection.lastTouchPointString = function(){
    if (android.selection.lastTouchPoint == null)
        return "undefined";
    return "{" + android.selection.lastTouchPoint.x + "," + android.selection.lastTouchPoint.y + "}";
};

android.selection.saveSelectionStart = function(){
    try {
        // Save the starting point of the selection
        var sel = window.getSelection();
        var range = sel.getRangeAt(0);
        var saveRange = document.createRange();
        saveRange.setStart(range.startContainer, range.startOffset);
        android.selection.selectionStartRange = saveRange;
    }
    catch (e) {
        window.TextSelection.jsError(e);
    }
};

android.selection.saveSelectionEnd = function(){
    try {
        // Save the end point of the selection
        var sel = window.getSelection();
        var range = sel.getRangeAt(0);
        var saveRange = document.createRange();
        saveRange.setStart(range.endContainer, range.endOffset);
        android.selection.selectionEndRange = saveRange;
    }
    catch (e) {
        window.TextSelection.jsError(e);
    }
};

/**
 * Sets the last caret position for the start handle.
 */
android.selection.setStartPos = function(x, y){
    try {
        android.selection.selectBetweenHandles(document.caretRangeFromPoint(x, y), android.selection.selectionEndRange);
    }
    catch (e) {
        window.TextSelection.jsError(e);
    }
};

/**
 * Sets the last caret position for the end handle.
 */
android.selection.setEndPos = function(x, y){
    try {
        android.selection.selectBetweenHandles(android.selection.selectionStartRange, document.caretRangeFromPoint(x, y));
    }
    catch (e) {
        window.TextSelection.jsError(e);
    }
};

android.selection.restoreStartEndPos = function() {
    try {
        android.selection.selectBetweenHandles(android.selection.selectionEndRange, android.selection.selectionStartRange);
    }
    catch (e) {
        window.TextSelection.jsError(e);
    }
};

/**
 *  Selects all content between the two handles
 */
android.selection.selectBetweenHandles = function(startCaret, endCaret) {
console.log("selectBetweenHandles()");
    try {
        if (startCaret && endCaret) {
            var rightOrder = startCaret.compareBoundaryPoints(Range.START_TO_END, endCaret) <= 0;
            if (rightOrder) {
                android.selection.selectionStartRange = startCaret;
                android.selection.selectionEndRange = endCaret;
            }
            else {
                startCaret = android.selection.selectionStartRange;
                endCaret = android.selection.selectionEndRange;
            }
            var range = document.createRange();
            range.setStart(startCaret.startContainer, startCaret.startOffset);
            range.setEnd(endCaret.startContainer, endCaret.startOffset);
            android.selection.clearSelection();
            var selection = window.getSelection();
            selection.addRange(range);
            android.selection.selectionChanged(rightOrder);
        }
        else {
            android.selection.selectionStartRange = startCaret;
            android.selection.selectionEndRange = endCaret;
        }
    }
    catch (e) {
        window.TextSelection.jsError(e);
    }
};
