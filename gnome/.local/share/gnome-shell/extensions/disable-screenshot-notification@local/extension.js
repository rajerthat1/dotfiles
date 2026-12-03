import St from 'gi://St';

import * as MessageTray from 'resource:///org/gnome/shell/ui/messageTray.js';
import {Extension} from 'resource:///org/gnome/shell/extensions/extension.js';

export default class DisableScreenshotNotificationExtension extends Extension {
    enable() {
        this._originalAddNotification = MessageTray.Source.prototype.addNotification;
        const originalAddNotification = this._originalAddNotification;

        MessageTray.Source.prototype.addNotification = function (notification) {
            if (notification.gicon instanceof St.ImageContent)
                return;

            return originalAddNotification.call(this, notification);
        };
    }

    disable() {
        if (this._originalAddNotification) {
            MessageTray.Source.prototype.addNotification = this._originalAddNotification;
            this._originalAddNotification = null;
        }
    }
}
