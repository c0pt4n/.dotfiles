;;; -*- lexical-binding: t; -*-

(defvar my/music-dir (expand-file-name "~/docs/music")
  "Root of the music library, shared by EMMS and MPD settings.")

(use-package emms
  :commands (emms
             emms-playlist-mode-go
             emms-pause
             emms-stop
             emms-next
             emms-previous
             emms-shuffle)
  :init
  (setq emms-source-file-default-directory my/music-dir
        emms-playlist-buffer-name "*Music*")
  :config
  (emms-all)

  (keymap-set emms-browser-mode-map "_" #'emms-volume-lower)
  (keymap-set emms-browser-mode-map "RET" #'emms-browser-add-tracks-and-play)
  (keymap-set emms-playlist-mode-map "_" #'emms-volume-lower)

  (setq emms-browser-default-browse-type 'info-title
        emms-browser-covers #'emms-browser-cache-thumbnail-async
        emms-browser-thumbnail-small-size 64
        emms-browser-thumbnail-medium-size 128)

  ;; MPD
  (setq emms-player-mpd-music-directory my/music-dir
        emms-volume-change-function #'emms-volume-mpd-change
        emms-player-list '(emms-player-mpd))

  (add-to-list 'emms-info-functions #'emms-info-mpd)

  (run-with-timer 0.1 nil #'emms-player-mpd-connect)

  (advice-add 'emms-stop :after #'emms-player-mpd-clear))

(defun my/update-emms-from-mpd ()
  "Update EMMS cache from MPD and refresh the browser if it is open."
  (interactive)
  (require 'emms)
  (message "Updating EMMS cache from MPD...")
  (emms-player-mpd-connect)
  (emms-cache-set-from-mpd-all)
  ;; The cache dump is asynchronous; queue a ping behind it so the refresh
  ;; runs only after every track has been applied to the cache.
  (emms-player-mpd-send
   "ping" nil
   (lambda (_closure _response)
     (message "EMMS cache updated.")
     (when-let* ((buffer (emms-browser-get-buffer)))
       (save-window-excursion
         (with-current-buffer buffer
           (emms-browse-by)))))))

(provide 'config/emms)
