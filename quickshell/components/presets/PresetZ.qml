import QtQuick
import QtQuick.Controls

Item {
    id: root

    // ===== CONFIG =====
    property var presets
    readonly property var safePresets: Array.isArray(presets) ? presets : []

    property int presetIndex: 0
    property var currentValue: null

    readonly property var value: safePresets.length > 0
        ? safePresets[presetIndex]?.value
        : null

    signal presetChanged(int index, var value)

    width: 200
    height: 30

    // ===== SYNC dari value ke index =====
    function syncFromValue() {
        if (!safePresets.length)
            return

        for (let i = 0; i < safePresets.length; i++) {
            if (safePresets[i].value === currentValue) {
                presetIndex = i
                return
            }
        }
    }

    onCurrentValueChanged: syncFromValue()
    onPresetsChanged: syncFromValue()

    // ===== UI =====
    SpinBox {
        id: spin

        anchors.fill: parent

        from: 0
        to: Math.max(0, safePresets.length - 1)
        value: root.presetIndex
        stepSize: 1
        editable: false

        // tampilkan label, bukan angka
        textFromValue: function(val) {
            return safePresets[val]?.label || ""
        }

        valueFromText: function(text) {
            for (let i = 0; i < safePresets.length; i++) {
                if (safePresets[i].label === text)
                    return i
            }
            return 0
        }

        onValueChanged: {
            if (value !== root.presetIndex) {
                root.presetIndex = value
                root.presetChanged(root.presetIndex, root.value)
            }
        }
    }
}
