#ifndef PLAYLISTMANAGER_H
#define PLAYLISTMANAGER_H

#include <QObject>
#include"playlismodel.h"
#include<QMediaPlayer>

class playlistmanager : public QObject
{
    Q_OBJECT
    Q_PROPERTY(bool shuffleMode READ isShuffleMode WRITE setShuffleMode NOTIFY shuffleModeChanged)
     Q_PROPERTY(int loopMode READ getLoopMode WRITE setLoopMode NOTIFY loopModeChanged) //have add

public:
     //have added new
    enum LoopMode {
        NoLoop = 0,
        LoopAll = 1,
        LoopOne = 2
    };
    Q_ENUM(LoopMode)
    //till
    explicit playlistmanager(PlaylisModel *model,QObject *parent = nullptr);
    void setPlayer(QMediaPlayer *player);
    Q_INVOKABLE void next();
    Q_INVOKABLE void prev();
    Q_INVOKABLE bool isShuffleMode() const;
    Q_INVOKABLE void setShuffleMode(bool mode);
    int getLoopMode() const;
    Q_INVOKABLE void setLoopMode(int mode);//added new
    //added new
    //Q_INVOKABLE void toggleMute();      // Must be Q_INVOKABLE
    //Q_INVOKABLE bool isMuted() const;   // Optional, but useful
    //Q_INVOKABLE void setMuted(bool mute);


signals:
    void shuffleModeChanged();
    //void setShuffleMode(bool mode);
    void loopModeChanged();//added new
  //added new
private slots:
    void onMediaStatusChanged(QMediaPlayer::MediaStatus status);

private:
    LoopMode m_loopMode = LoopAll;  //added new
    PlaylisModel *model;
    int currentindex;
    QMediaPlayer *player;


    bool m_shuffleMode = false;
    bool m_muted = false;
};

#endif // PLAYLISTMANAGER_H

