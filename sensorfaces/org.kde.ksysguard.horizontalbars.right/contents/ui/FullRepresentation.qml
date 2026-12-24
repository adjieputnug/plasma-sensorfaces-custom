/*
    SPDX-FileCopyrightText: 2019 Marco Martin <mart@kde.org>
    SPDX-FileCopyrightText: 2019 David Edmundson <davidedmundson@kde.org>
    SPDX-FileCopyrightText: 2019 Arjen Hiemstra <ahiemstra@heimr.nl>

    SPDX-License-Identifier: LGPL-2.0-or-later
*/

import QtQuick
import QtQuick.Layouts
import QtQuick.Controls as QQC2

import org.kde.kirigami as Kirigami

import org.kde.ksysguard.sensors as Sensors
import org.kde.ksysguard.faces as Faces
import org.kde.ksysguard.formatter as Formatter

import org.kde.quickcharts as Charts
import org.kde.quickcharts.controls as ChartsControls

Faces.SensorFace {
    id: root

    // Arbitrary minimumWidth to make easier to align plasmoids in a predictable way
    Layout.minimumWidth: Kirigami.Units.gridUnit * 8
    Layout.preferredWidth: titleMetrics.width

    contentItem: ColumnLayout {
        spacing: 2

        QQC2.Label {
            id: heading
            Layout.fillWidth: true
            horizontalAlignment: Text.AlignRight
            elide: Text.ElideRight
            text: root.controller.title
            visible: root.controller.showTitle && text.length > 0
            color: Kirigami.Theme.textColor
            font.bold: true
            font.weight: Font.Bold
            font.pointSize: Kirigami.Theme.defaultFont.pointSize * 1.15
            TextMetrics {
                id: titleMetrics
                font: heading.font
                text: heading.text
            }
        }

        Kirigami.Separator {
            Layout.fillWidth: true
            Layout.bottomMargin: 2
            visible: heading.visible
        }

        Repeater {
            model: root.controller.highPrioritySensorIds

            ColumnLayout {
                Layout.fillWidth: true
                Layout.bottomMargin: 2
                spacing: 0
                Bar {
                    sensor: sensor
                    controller: root.controller
                    color: root.colorSource.map[modelData]
                }
                ChartsControls.LegendDelegate {
                    readonly property bool isTextOnly: index >= root.controller.highPrioritySensorIds.length

                    Layout.fillWidth: true
                    Layout.minimumHeight: isTextOnly ? 0 : implicitHeight

                    name: root.controller.sensorLabels[sensor.sensorId] || sensor.name
                    shortName: root.controller.sensorLabels[sensor.sensorId] || sensor.shortName
                    value: sensor.formattedValue
                    indicator: Item {}

                    maximumValueWidth: Kirigami.Units.gridUnit * 2

                    Sensors.Sensor {
                        id: sensor
                        sensorId: modelData
                        updateRateLimit: root.controller.updateRateLimit
                    }
                }
                Bar {
                    visible: String(modelData).endsWith("/usedVram") && (sensor.maximum > 0)
                    Layout.topMargin: 4
                    sensor: sensor
                    controller: root.controller
                    color: root.colorSource.map[modelData]
                    invertedFree: true
                }
                ChartsControls.LegendDelegate {
                    visible: String(modelData).endsWith("/usedVram") && (sensor.maximum > 0)
                    Layout.fillWidth: true
                    Layout.minimumHeight: implicitHeight

                    name: "GPU Free Memory"
                    shortName: "GPU Free Memory"
                    value: Formatter.Formatter.formatValue(Math.max(0, sensor.maximum - (sensor.value ?? 0)), sensor.unit)
                    indicator: Item {}

                    maximumValueWidth: Kirigami.Units.gridUnit * 2
                }
            }
        }
        Kirigami.Separator {
            Layout.fillWidth: true
            visible: root.controller.lowPrioritySensorIds.length > 0
        }
        Repeater {
            model: root.controller.lowPrioritySensorIds
            ChartsControls.LegendDelegate {

                Layout.fillWidth: true
                Layout.minimumHeight: implicitHeight

                name: root.controller.sensorLabels[sensor.sensorId] || sensor.shortName
                value: sensor.formattedValue
                indicator: Item {}

                maximumValueWidth: Kirigami.Units.gridUnit * 2

                Sensors.Sensor {
                    id: sensor
                    sensorId: modelData
                    updateRateLimit: root.controller.updateRateLimit
                }
            }
        }


        Item { Layout.fillWidth: true; Layout.fillHeight: true }
    }
}
