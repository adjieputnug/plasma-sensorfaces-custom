/*
    SPDX-FileCopyrightText: 2020 Marco Martin <mart@kde.org>
    SPDX-FileCopyrightText: 2019 David Edmundson <davidedmundson@kde.org>
    SPDX-FileCopyrightText: 2019 Arjen Hiemstra <ahiemstra@heimr.nl>

    SPDX-License-Identifier: LGPL-2.0-or-later
*/

import QtQuick
import QtQuick.Layouts
import QtQuick.Controls

import org.kde.kirigami as Kirigami

import org.kde.ksysguard.sensors as Sensors
import org.kde.ksysguard.faces as Faces

import org.kde.quickcharts as Charts
import org.kde.quickcharts.controls as ChartsControls

ProgressBar {
    id: bar

    Layout.fillWidth: true

    property Sensors.Sensor sensor
    property Faces.SensorFaceController controller
    property color color
    property bool invertedFree: false

    readonly property real rangeFrom: controller.faceConfiguration.rangeFrom * controller.faceConfiguration.rangeFromMultiplier
    readonly property real rangeTo: controller.faceConfiguration.rangeTo * controller.faceConfiguration.rangeToMultiplier

    value: {
        const raw = sensor?.value ?? 0
        return invertedFree ? Math.max(0, to - raw) : raw
    }
    from: controller.faceConfiguration.rangeAuto ? sensor.minimum : rangeFrom
    to: controller.faceConfiguration.rangeAuto ? sensor.maximum : rangeTo

    topPadding: topInset
    bottomPadding: bottomInset

    readonly property bool isFreeSensor: {
        if (invertedFree) {
            return true
        }
        const id = sensor ? String(sensor.sensorId).toLowerCase() : ""
        return id.endsWith("/free") || id.endsWith("/freepercent")
    }
    readonly property real usageRatio: isFreeSensor ? (1.0 - bar.position) : bar.position
    readonly property color dynamicColor: {
        if (!sensor || bar.to <= bar.from) {
            return bar.color
        }
        if (usageRatio > 0.85) {
            return "#EF5350" // Critical
        } else if (usageRatio >= 0.75) {
            return "#FFCA28" // Warning
        } else {
            return "#66BB6A" // Normal
        }
    }

    contentItem: Item {
        Rectangle {
            x: bar.mirrored ? parent.width - width : 0
            width: bar.position * parent.width
            height: parent.height
            color: bar.dynamicColor
            radius: height / 2

            Behavior on color {
                ColorAnimation { duration: 300 }
            }
        }
    }

    background: Rectangle {
        implicitWidth: 100
        implicitHeight: Kirigami.Units.largeSpacing
        color: Kirigami.ColorUtils.linearInterpolation(Kirigami.Theme.backgroundColor, Kirigami.Theme.textColor, 0.1)
        radius: height / 2
    }
}
