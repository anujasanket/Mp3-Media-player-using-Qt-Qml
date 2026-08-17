#include "playlistmanager.h"
#include<QDebug>
#include <QRandomGenerator>
playlistmanager::playlistmanager(PlaylisModel *model,QObject *parent)
    : QObject{parent}
{
    this->model=model;
    currentindex=0;

}
void playlistmanager::setPlayer(QMediaPlayer *player)
{
    // this->player=player;
    // QString song=model->getSongAt(currentindex);
    // player->setSource(song);

    //added new

    this->player = player;
    if (!player) return;

    // Play first song
    if (model->rowCount() > 0) {
        player->setSource(QUrl::fromLocalFile(model->getSongAt(currentindex)));
    }

    // Connect end of song to auto next
    connect(player, &QMediaPlayer::mediaStatusChanged, this, &playlistmanager::onMediaStatusChanged);

}
void playlistmanager::next()
{
    // // currentindex++;
    // // QString song=model->getSongAt(currentindex);
    // // player->setSource(song);
    // // player->play();
    // if (m_shuffleMode) {
    //     int total = model->rowCount();
    //     if (total > 0) {
    //         int newIndex;
    //         do {
    //             newIndex = QRandomGenerator::global()->bounded(total);
    //         } while (newIndex == currentindex && total > 1);  // avoid same song again
    //         currentindex = newIndex;
    //     }
    // } else {
    //     currentindex++;
    //     if (currentindex >= model->rowCount())
    //         currentindex = 0; // repeat playlist
    // }

    // QString song = model->getSongAt(currentindex);
    // player->setSource(song);
    // player->play();

    //added new
    int total = model->rowCount();
    //added new
    if (total == 0 || !player) return;
    if (m_shuffleMode && total > 1) {
        int newIndex;
        do { newIndex = QRandomGenerator::global()->bounded(total); }
        while (newIndex == currentindex);
        currentindex = newIndex;
    } else {
        if (m_loopMode == LoopOne) {
            // Do nothing, repeat same song
        } else {
            currentindex++;
            if (currentindex >= total) {
                if (m_loopMode == LoopAll)
                    currentindex = 0;  // wrap around
                else
                    currentindex = total - 1; // stay at last song
            }
        }

    }
    QString song = model->getSongAt(currentindex);
    player->setSource(song);
    player->play();
}
void playlistmanager::prev()
{


    //add new
    int total = model->rowCount();
    if (total == 0 || !player) return;

    if (m_shuffleMode && total > 1) {
        int newIndex;
        do {
            newIndex = QRandomGenerator::global()->bounded(total);
        } while (newIndex == currentindex);
        currentindex = newIndex;
    } else {
        currentindex--;
        if (currentindex < 0) {
            if (m_loopMode == LoopAll)
                currentindex = total - 1; // wrap to last song
            else
                currentindex = 0; // stay at first song
        }
    }
    //til




    // if(currentindex)
    //   currentindex--;
    QString song=model->getSongAt(currentindex);
    player->setSource(song);
    player->play();

}
bool playlistmanager::isShuffleMode() const
{
    return m_shuffleMode;   // you must have this variable
}

void playlistmanager::setShuffleMode(bool mode)
{
    m_shuffleMode = mode;
    emit shuffleModeChanged();
}
//added new

int playlistmanager::getLoopMode() const { return m_loopMode; }

void playlistmanager::setLoopMode(int mode) {
    if (m_loopMode != mode) {
        m_loopMode = static_cast<LoopMode>(mode);
        emit loopModeChanged();
    }
}

//added new

void playlistmanager::onMediaStatusChanged(QMediaPlayer::MediaStatus status)
{
    if (!player || model->rowCount() == 0)
        return;
    if (status == QMediaPlayer::EndOfMedia) {
        next();
        // QString song = model->getSongAt(currentindex);
        // player->setSource(QUrl::fromLocalFile(song));
        // player->play();
    }
}

//added new


