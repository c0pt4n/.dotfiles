;;; -*- lexical-binding: t; -*-

(use-package elfeed
  :config
  (setopt elfeed-feeds
          '(("https://www.debian.org/News/news" linux debian)
            ("https://voidlinux.org/atom.xml" linux voidlinux)
            ("https://archlinux.org/feeds/news/" linux archlinux)
            ("https://suckless.org/atom.xml" linux suckless)
            ("http://neovim.io/news.xml" tools neovim)
            ("https://portswigger.net/research/rss" security pentest web)
            ("https://portswigger.net/daily-swig/rss" security news)
            ("https://googleprojectzero.blogspot.com/feeds/posts/default" security exploit research)
            ("https://blog.assetnote.io/feed.xml" security bughunting research)
            ("https://labs.watchtowr.com/rss/" security exploit research)
            ("https://blog.projectdiscovery.io/rss/" security bughunting tools)
            ("https://www.intigriti.com/blog/feed" security bughunting)
            ("https://hackerone.com/blog.rss" security bughunting)
            ("https://www.pentestpartners.com/feed/" security pentest)
            ("https://posts.specterops.io/feed" security pentest redteam)
            ("https://www.trustedsec.com/feed/" security pentest redteam)
            ("https://sensepost.com/rss.xml" security pentest)
            ("https://krebsonsecurity.com/feed/" security news)
            ("https://www.exploit-db.com/rss.xml" security exploit cve)
            ("https://packetstormsecurity.com/headlines.xml" security exploit news))))

(provide 'config/feed)
