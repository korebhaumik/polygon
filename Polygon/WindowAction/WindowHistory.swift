/// WindowHistory.swift

import Foundation

class WindowHistory {
    
    var restoreRects = [CGWindowID: CGRect]() // the last window frame that the user positioned
    
    var lastPolygonActions = [CGWindowID: PolygonAction]() // the last window frame that this app positioned
    
    var preMaximizeRects = [CGWindowID: CGRect]() // the normalized window frame right before this app last maximized / almost maximized it

    func recordAction(windowId: CGWindowID?,
                      resultingRect: CGRect,
                      action: WindowAction,
                      subAction: SubWindowAction?,
                      incrementCount: Bool = true) {
        guard let windowId else { return }
        let newCount: Int
        if let lastPolygonAction = lastPolygonActions[windowId],
           lastPolygonAction.action == action {
            newCount = incrementCount ? lastPolygonAction.count + 1 : lastPolygonAction.count
        } else {
            newCount = 1
        }

        lastPolygonActions[windowId] = PolygonAction(
            action: action,
            subAction: subAction,
            rect: resultingRect,
            count: newCount
        )
    }
}
