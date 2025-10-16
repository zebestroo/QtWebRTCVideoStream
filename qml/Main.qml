import QtQuick 2.15
import QtQuick.Window 2.15
import QtWebEngine 1.15
import QtQuick.Layouts
import QtQuick.VirtualKeyboard
import QtQuick.VirtualKeyboard.Settings
import QtQuick.VirtualKeyboard.Components


Window {
    id: mainScene
    visible: true
    width: 1920
    height: 1000
    title: qsTr("WebEngine Example")

    Image {
        anchors.fill: parent
        source: "../images/fonovaya.jpg"
        fillMode: Image.PreserveAspectCrop
        cache: true
        z: -1
    }

    Row {
        id: mainRow

        Column {
            id: leftCtrlCol
            width: 320 
            height: parent.height


            Item {
                width: parent.width
                height: parent.height

                Image {
                    id: leftCtrl
                    source: "../images/leftControlWhite.png"
                    width: 250
                    fillMode: Image.PreserveAspectFit
                    //anchors.centerIn: parent
                    anchors.bottom: parent.bottom
                    anchors.horizontalCenter: parent.horizontalCenter
                    anchors.bottomMargin: 50
                }
            }
        }


        Column {
            id: dataCol

            Item {
                id: topCtrlEmpty
                width: 1280
                height: 50
            }

            WebEngineView {
                id: webSrcreen
                width: 1280
                // height: mainScene.height
                height: 900
                url: Qt.resolvedUrl("../html/view.html")
                settings.javascriptEnabled: true
                settings.localContentCanAccessRemoteUrls: true
                settings.localContentCanAccessFileUrls: true
                //settings.backgroundColor: "transparent"

                onFeaturePermissionRequested: (url, feature) => {
                    if (feature === WebEngineView.MediaAudioCapture || feature === WebEngineView.MediaVideoCapture) {
                        webview.setFeaturePermission(url, feature, WebEngineView.PermissionGrantedByUser)
                    }
                }
            }

            Item {
                id: bottomCtrlEmpty
                width: 1280
                height: 50
            }

        }

        Column {
            id: rightCtrlCol
            width: 320 
            height: parent.height


            Item {
                width: parent.width
                height: parent.height

                Image {
                    id: rightCtrl
                    source: "../images/rightControlWhite.png"
                    width: 250
                    fillMode: Image.PreserveAspectFit
                    //anchors.centerIn: parent
                    anchors.bottom: parent.bottom
                    anchors.horizontalCenter: parent.horizontalCenter
                    anchors.bottomMargin: 50
                }
            }
        }
    }
}

