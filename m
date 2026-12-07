Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796646816;
	b=zqZXkqDXwDYEoV2C+tgvzbCnUUBqIYSRnFYUQ70isf5tHRQ9y/ItJRC6vqmUzPAlREB+
	 7+9nypTe3QOEWv3IdLzGos9NZrW1Nhr7NtJwDxr1z6twmxBlyRoTLBK+64uPOqYaCvEuJ
	 WOY4h4Vw9/p9ze58mlVGpEhIUkXSLZxLIoiOWTS4gXfe4RWQfBXgQ5aKCUyFqtK7mZQnF
	 R7+L7t4Ub7VdPVxFvV08tHh1mGWYdlHZbUhKASLnc9z64UTyGIV2/CRRlqT5Fcbe5WoJo
	 nQ+26r1XqmiffeWsHKpYfbmmoah8AnrNgaYC+mIMzFPV4OOkcyXT63fvRZg5wkITHnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646816;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=SYMsWEM0trzxpQ8XynmxskEGFgRq+5tYfzRTptzPw7A=;
	b=jjHgaK15bz4wT91mhO2x9UFWL73j1KE8CsiMHkMU+UJ/zrJRg2+WDjlaPUtl5RMhjlqg
	 h70MH1dDPBzeT4tA9ocNieRH/D+rWdUmdbV1YFZIHD+skzOw6KO4JESa+sb5/XKekW62b
	 H+m31n175qMrqU73rqJo9ocEEvX8OkHlYK71ckYw160ROnh8cnTOtLsKI5LyjEU8vjiFw
	 t+ip/MqPifAuXucMih0ABJEFXpggOcI8DHbR6wmNIe4Z+Cv964Y35bt8GgDtGuI3wM3kg
	 nTRdnWpLy/RpVAuDsJjVJo3wUJu1CpFF+zpuCXiHceK4Ha9d17u4Ubda6WT9Nk4IFfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A00D0606A322
	for <linux-btrfs@vger.kernel.org>; Mon,  7 Dec 2026 12:33:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A00D0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-4ab8b4887d4so1884386b6e.1
        for <linux-btrfs@vger.kernel.org>; Mon, 07 Dec 2026 04:33:36 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796646816; x=1797251616;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SYMsWEM0trzxpQ8XynmxskEGFgRq+5tYfzRTptzPw7A=;
        b=PFUGM2eLl7GGZ+tTE6OwGVqROeWY3edJaR2qMIgib/t5KyVlVKjVBATL5vJpc+vb31
         WZM0NAKhHt/abWBCxUb2iB1XLlI/WBcGBG0QXm3jfhOisyu0hoCtQAZoYLtn/y+Dbc1S
         rB4QyMARp4FuZCJJNTSvkBkox0NM7l9M2O9xnhgnGSxVqq7bKLQZ2txejrjBcfm3ydtp
         58BdxLjkL72pIO8uhOeFvd43nZs29D/GgZTlb/8hgV9A9120hy48TnVb3mT8ot6gHqvL
         u7XgMy4zJTGs37AnlZHr0GejDEbnoLs5GKEMBaFcXA5vxqyiKkBlbPMCz2hOI+UYWwFX
         mv9Q==
X-Forwarded-Encrypted: i=1; AL+hErFGdZtL01Xkf3MmHJ5dVRVuVWa1tlIDYNkeey5SgFrRYSCtEpRK43sUXXzd9O87MZkPcbnsEODPj4egTQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z9lZagCCmXWSxVHgpxg7CN8Gh/PLVosKknVxs+G5TYA/EpYBxcD
	gRQZD2ejzRMvy99TbcD/weNzMqLMiZ0lgfjmBJhgFBwz31Tjz4QQgcUQDfC6yJ1nCWqeRIjQKPv
	8U9ED+5hrGK4VI+9T1yZpH1sTfhQXx6RbIWro+xA+zVELbgqSPrHJcZnrb5o=
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:2396:b0:4d3:6be7:c64a with SMTP id
 5614622812f47-57f201c8fd0mr8547065b6e.0.1796646815899; Mon, 07 Dec 2026
 04:33:35 -0800 (PST)
Date: Mon, 07 Dec 2026 04:33:35 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b16a79f.fe9f304b.d2479.019c.GAE@google.com>
Subject: [syzbot] Monthly btrfs report (Dec 2026)
From: syzbot <syzbot+list42aefb256228ee08ba32@syzkaller.appspotmail.com>
To: dsterba@suse.com, linux-btrfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello btrfs maintainers/developers,

This is a 31-day syzbot report for the btrfs subsystem.
All related reports/information can be found at:
https://syzkaller.appspot.com/upstream/s/btrfs

During the period, 4 new issues were detected and 0 were fixed.
In total, 29 issues are still open and 122 have already been fixed.
There are also 17 low-priority issues.

Some of the still happening issues:

Ref  Crashes Repro Title
<1>  220     Yes   WARNING in btrfs_run_delayed_refs (2)
                   https://syzkaller.appspot.com/bug?extid=810ea5febd3b79bdd384
<2>  117     Yes   INFO: task hung in __alloc_workqueue (2)
                   https://syzkaller.appspot.com/bug?extid=ead9101689c4ca30dbe8
<3>  110     Yes   WARNING in btrfs_finish_one_ordered
                   https://syzkaller.appspot.com/bug?extid=6e54e639e7b934d64304
<4>  85      No    possible deadlock in kernfs_add_one
                   https://syzkaller.appspot.com/bug?extid=f50d605480fdec503770
<5>  42      Yes   WARNING in btrfs_add_to_free_space_tree (2)
                   https://syzkaller.appspot.com/bug?extid=554a2e08e4abc56984a9
<6>  38      No    WARNING in btrfs_put_transaction (6)
                   https://syzkaller.appspot.com/bug?extid=08b7cbf4e9ac1f9139bf
<7>  27      Yes   WARNING in __add_block_group_free_space
                   https://syzkaller.appspot.com/bug?extid=6931616d57696102d8aa
<8>  25      No    WARNING in __btrfs_update_delayed_inode (4)
                   https://syzkaller.appspot.com/bug?extid=768687d6d7c96a124e24
<9>  21      Yes   WARNING in can_finish_ordered_extent
                   https://syzkaller.appspot.com/bug?extid=085adc3f91549d11066a
<10> 1569    Yes   WARNING in btrfs_chunk_alloc
                   https://syzkaller.appspot.com/bug?extid=e8e56d5d31d38b5b47e7

---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

To disable reminders for individual bugs, reply with the following command:
#syz set <Ref> no-reminders

To change bug's subsystems, reply with:
#syz set <Ref> subsystems: new-subsystem

You may send multiple commands in a single email message.
