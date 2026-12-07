#!/usr/bin/osascript -l JavaScript
// Adds Spaces (Desktops) until the wanted count is reached.
// Mission Control UI is not exposed to UI scripting, so the "+" button is clicked with synthetic mouse events.
// Needs the terminal app allowed in Privacy & Security > Device Control and Data Access. Usage: osascript -l JavaScript macOS/addSpaces.js [count]

ObjC.import('Cocoa');

const PLUS_OFFSET_X = 40;  // "+" button: distance from the screen edge (left, or right as fallback)
const PLUS_Y = 80;         // "+" button: distance from the top edge of the screen
const MAX_ATTEMPTS = 8;

const app = Application.currentApplication();
app.includeStandardAdditions = true;

function run(argv) {
  const wanted = argv.length ? parseInt(argv[0], 10) : 4;

  if (spacesCount() >= wanted) {
    console.log('---> ' + spacesCount() + ' Spaces available already.');
    return;
  }

  app.doShellScript("open -a 'Mission Control'");
  sleep(1.5);

  // The "+" button is on the left edge, but on some systems it is on the right edge: try left first, then right.
  const screenWidth = $.NSScreen.mainScreen.frame.size.width;
  const sides = [PLUS_OFFSET_X, screenWidth - PLUS_OFFSET_X];
  let side = 0;
  let attempts = 0;
  while (spacesCount() < wanted && attempts < MAX_ATTEMPTS) {
    attempts++;
    const before = spacesCount();
    clickPlus(sides[side]);
    if (spacesCount() <= before) {
      side = (side + 1) % sides.length;  // no new Space added - try the other side next
    }
  }

  app.doShellScript("open -a 'Mission Control'");  // toggles Mission Control off
  sleep(1);

  if (spacesCount() < wanted) {
    console.log('ERROR: Could not add Spaces automatically (' + spacesCount() + '/' + wanted + '). Add them manually in Mission Control.');
    $.exit(1);
  }
  console.log('---> ' + spacesCount() + ' Spaces available.');
}

function clickPlus(x) {
  moveTo(x, 0);       // top edge reveals the Spaces bar
  sleep(1);
  moveTo(x, PLUS_Y);
  sleep(0.3);
  click(x, PLUS_Y);
  sleep(1.5);
}

function spacesCount() {
  const cmd = "defaults read com.apple.spaces | awk '/Spaces =/,/\\);/' | grep ManagedSpaceID | wc -l | tr -d ' '";
  return parseInt(app.doShellScript(cmd), 10);
}

function sleep(seconds) {
  $.NSThread.sleepForTimeInterval(seconds);
}

function post(type, x, y) {
  const ev = $.CGEventCreateMouseEvent($(), type, $.CGPointMake(x, y), $.kCGMouseButtonLeft);
  $.CGEventPost($.kCGHIDEventTap, ev);
}

function moveTo(x, y) {
  post($.kCGEventMouseMoved, x, y);
}

function click(x, y) {
  post($.kCGEventLeftMouseDown, x, y);
  sleep(0.05);
  post($.kCGEventLeftMouseUp, x, y);
}
