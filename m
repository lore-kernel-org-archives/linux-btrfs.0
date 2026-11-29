Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795957838;
	b=o1frn8ycDMvOzj5UyArQjNet4sxHgqcVzVfjNoA6QNcmzD62+5M8GeEaESbQtGeCt1H6
	 l2DBv3k3ibpWre5qUCSz3YQY8MrI1u2wnts2jtS1rj688K/AzDyywbZPPbA5hZXCYGblf
	 BClY2gR/7T+WIL3qEzqD4025+fplmJuT5/1N6qHGK9kyYylNr9Cyp3eujKz68JXhyXlHy
	 z8atjCTe45xxNy+JbnQpRhP/yq8dGSn7q8zkGtkAs6mWMa7/hpNR4wgc72pSrjF77Y1qJ
	 rOhYVwvtCVJk+OMQkkIoikvL2egIarI/F36nugnFR9513Z4vGn5Soep7u9xKzmdAPsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795957838;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=40SoilEFJD1KLyo0u6fuFjRTobROX8sdbcMWh/KVnyU=;
	b=0znryOOJ2uwSDCwGnau66o0ElnUyDrY9EvED0AvJJUyTq1WUxJzbXzSJbopN3pqA4RJq
	 rSGSllssI6VMdgmUz8YAKPLsaB6+RNE0dCYoA+yJh3bVjg+3UXqb3lR73Fdlg0/cIE76H
	 v0JFge1txJQM6FX72HyaG+CwrPbdRg+BZv9wYziMioWrySKZPAFQX77b0LwgX6+9vveTr
	 8dKyCTsA9mB3xk9+BE/xiQWey7rwnZeFVM4loFaqnm/KEuDC+gTJ0buz7isj8MojzSvc6
	 o95HtHXoE29aRfCMNf6bIWJxMtZEZj6P2HZlBY9qRH3+sA/qnaN8Rye4ELc5ShnmnVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q2f9UMwH;
	arc=none smtp.remote-ip=209.85.167.47
Received: from mail-lf1-f47.google.com (mail-lf1-f47.google.com [209.85.167.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8821F606A32D
	for <linux-btrfs@vger.kernel.org>; Sun, 29 Nov 2026 13:10:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8821F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q2f9UMwH
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5be4b61fd3dso8686615e87.3
        for <linux-btrfs@vger.kernel.org>; Sun, 29 Nov 2026 05:10:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795957837; x=1796562637; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=40SoilEFJD1KLyo0u6fuFjRTobROX8sdbcMWh/KVnyU=;
        b=q2f9UMwH0PYqycAYAj27HNkv10Mv/8pkPhTpxhgaM2guXNxhajrE8n83Yu+Y/19Zb+
         jhxWP4qifxcquuJtVf9Pc3mwXD/tflmNPxE7Jje9RPZzdEQvFl4ZCMPyUDdkCjWtUGch
         AE+ZGdpGZL80na3dxFgMAe0D1YK4bQ9axJgqWQ1RrISDd/QeDMyvXKSdxLrN0Iay4Y5C
         pAobbN89q2TcxdlQQQoPWXpirJCR+Yu0IP7vXHjVnyWSzvydmiweUpEzIEZl5q4lbmzz
         MBbpJsyNO2WtE9ybqtPDeFfsMUxcvi7WVWDB1wxqCb6GeqbqfrtYw1uwUBev44Uy+of5
         NZFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795957837; x=1796562637;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=40SoilEFJD1KLyo0u6fuFjRTobROX8sdbcMWh/KVnyU=;
        b=Biz6LWSWIdB3xbWlZO85iu5q5roKZH1IDrI3gt038gZZ5U4q9/GEJ48CLf9aq7Qrde
         thoKQ3INJbIZYtK0zml2pit2K69d12yo9TLIxCF9FfoqA69uH4he8FdP/2wB/94DOmfm
         Fs7U8dACzXxfTc+EbcfSsrmLrrH+9KHu1KfzOHNkKDXb7/xl0x96zfVhK2otXPQTisse
         9wuaun1ks3iniGziS67E9QnpA25gbT6sd4eHHMIqjXOnWQJu7jEnoPnORPlxSz2zf+47
         qLIgrciP9mcqaD5S5II0MqEDyoi55tabYShixDnmeK25eL4pi/SFiBqd240yK4H4Tf8o
         s8uA==
X-Forwarded-Encrypted: i=1; AL+hErHsWzwyoOac9UJQBR7OVMTpdjbdkTDaDbQiH02Iepj6SNiH/jyp0HDvfB4gPXQ6jewIrKvsm8C9Rxousw==@vger.kernel.org
X-Gm-Message-State: APuU4Z/etbR7Vu206dX7R3X2i6vNRBBLF3j5Ez0oNuMF46hpxmrVelvx
	lFMGk9dzO+WbE4RC0GisFojVHd+HYbVxqCw8dHHQGdTlzNpwNMXlzJxd
X-Gm-Gg: AZFdTZdvT1ppym6r2CLDvLUl23BbBbtpBmpM/iOg/+E/MDH3Zi4rYb0SY9RNA5sff9z
	DPgyNfCCFaGQmiDEeHf3zrOKgdF9CMHc66D4Ieq3zeODwtn8HZPxbisi2dvmp29vIGkww0R/fjY
	JqPlJAi5KY+ykWhssl8SmCpnVXxWqwx1pnr4uuQkxZtuYbAKpJ+drGU2fiPdq+JcIZnipEl3Nou
	dFD2nI+wGqvoYJPblzjepd2rFfmG94MfwdMSJQ+AaUZkXQ5zowKDBqfQr+hyZU2Pv7qfU8QRfjG
	iuSB5V2ivxjnevT6Xqc+rOfFt6A3o2S/cHVSBLg8sVZt0fS1xTSOX28V39B/c2meNgWDiEA4T5t
	Iji7Ub217ysJLUa9rbg+n2o1NvpXRodWFRZwfwZ8LbYREaI/Y71bzHjdyafXveNUH8XQHUYfryp
	+m/+4ova5UpMRve2CTZztMi4hvwh56MF7m2NB+ZrJF5PZQCQKOsW8dBT0rAMWxaDSle7lCdZ0yM
	CMRAaEAgdJhajrif0LSqQmQqlVekg5cConXKkwkqhNKaubf91EDM3zxDLXCdffUa0bQb29l2McS
	MVWXWF1jZaSObeLZQlUEfrdDkV+GuUU4CjG/SQWZo0WwkDDXlmQ1Uc83k3P/E484MkLyTE4YD+M
	Iq2xneEXI+diUx8D07TJb18P4y6Mlnfz72mp7FTle7CkQ9laXU74Jkpj5L7c=
X-Received: by 2002:a05:6512:401d:b0:5c3:38ba:937b with SMTP id 2adb3069b0e04-5c338ba94bamr2805257e87.36.1795957836439;
        Sun, 29 Nov 2026 05:10:36 -0800 (PST)
Received: from Lauri-G-Pro-14-M4.intra.lakuz.com (n2vuxeelhjcjzleaeka-1.v6.elisa-laajakaista.fi. [2001:99a:2ab:bb00:297d:e668:90c3:9a3a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3ae8050fdeasm80640031fa.15.2026.11.29.05.10.35
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 05:10:36 -0800 (PST)
From: Lauri Gates <lauri.gates@gmail.com>
To: koraynilay <koray.fra@gmail.com>
Cc: Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Eric Biggers <ebiggers@kernel.org>,
	"Theodore Y . Ts'o" <tytso@mit.edu>,
	Jaegeuk Kim <jaegeuk@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	Jan Kara <jack@suse.cz>,
	Alexander Aring <alex.aring@gmail.com>,
	"Darrick J . Wong" <djwong@kernel.org>,
	Andrey Albershteyn <aalbersh@kernel.org>,
	Amir Goldstein <amir73il@gmail.com>,
	Miklos Szeredi <miklos@szeredi.hu>,
	=?UTF-8?q?Pali=20Roh=C3=A1r?= <pali@kernel.org>,
	Christoph Hellwig <hch@infradead.org>,
	Dave Chinner <dgc@kernel.org>,
	linux-btrfs@vger.kernel.org,
	linux-xfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	ntfs@lists.linux.dev,
	linux-nfs@vger.kernel.org,
	linux-api@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-unionfs@vger.kernel.org
Subject: Re: [PATCH v3 2/5] vfs: add xflags masks to fileattr API
Date: Sun, 29 Nov 2026 15:10:24 +0200
Message-ID: <20261129131024.92875-1-lauri.gates@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261129024233.2361718-3-koray.fra@gmail.com>
References: <20261129024233.2361718-3-koray.fra@gmail.com>
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Sun, Nov 29, 2026 at 03:42:30AM +0100, koraynilay wrote:
> +	if (fa->flags_valid) {
> +		/*
> +		 * Assume that if the filesystem supports masks it supports its
> +		 * writable FS_*_FL flags via FS_XFLAG_* and fsx_xflags_rw_mask.
> +		 */
> +		changed = fa->flags ^ old_ma->flags;
> +		if (changed & ~xflags_to_flags(old_ma->fsx_xflags_rw_mask))
> +			return -EOPNOTSUPP;

I would like to ask for a change here before v4: let FS_IOC_SETFLAGS
keep working for flags that the rw mask cannot express, instead of
failing with EOPNOTSUPP. A sketch and the reason follow; would you take
something like it?

I ran into this assumption while putting the may-share flag from the
FIEMAP thread [1] on top of v3, in a series I have not posted yet. The
flag is read-only, so it is reported through fa_xflags_ro_mask, which
the VFS fills only when the filesystem sets has_masks. My series
therefore sets has_masks for ocfs2 as well as xfs. On ocfs2 that broke
FS_IOC_SETFLAGS for six flags it accepts today. Five have no FS_XFLAG_*
counterpart: SECRM, UNRM and NOTAIL on files, DIRSYNC and TOPDIR on
directories. The sixth is COMPR, whose xflag from 3/5 is read-only, so
it can never be in fsx_xflags_rw_mask. Each set failed with EOPNOTSUPP
(QEMU, v7.4-rc1 plus v3 1-3 and my series); without my series all six
work.

ocfs2 is only the first case. Of the filesystems in v3 only ntfs sets
has_masks, but ext4 (DIRSYNC, TOPDIR, JOURNAL_DATA, EXTENTS) and btrfs
(DIRSYNC, NOCOW) have the same kind of flags, so neither could set it
without losing chattr for them. COMPR on btrfs is the case Amir asked to
footnote in 5/5 as "RW only via SETFLAGS": with masks, chattr +c would
fail the same way, and the footnote would no longer be true. With the
fallback below it stays true. FS_IOC_FSSETXATTR is not affected, since
it has never been able to set these flags.

The sketch, against v3 2/5: when an FS_IOC_SETFLAGS call changes a flag
that the rw mask cannot express, give the filesystem the full
read-modify-write request it got before masks. The check quoted above
can then never fire, so the sketch removes it:

--- a/fs/file_attr.c
+++ b/fs/file_attr.c
@@ static int fileattr_set_rmw_to_mask(struct file_kattr *fa,
 	if (fa->flags_valid) {
-		/*
-		 * Assume that if the filesystem supports masks it supports its
-		 * writable FS_*_FL flags via FS_XFLAG_* and fsx_xflags_rw_mask.
-		 */
-		changed = fa->flags ^ old_ma->flags;
-		if (changed & ~xflags_to_flags(old_ma->fsx_xflags_rw_mask))
-			return -EOPNOTSUPP;
-
-		changed = flags_to_xflags(changed);
+		changed = flags_to_xflags(fa->flags ^ old_ma->flags);
 	} else { /* if (fa->fsx_valid) */
@@ static int fileattr_set_convert(struct file_kattr *fa,
-	if (old_ma->has_masks)
+	/*
+	 * A masked request names only flags with an FS_XFLAG_* counterpart.
+	 * FS_IOC_SETFLAGS changing any other flag (e.g. FS_DIRSYNC_FL) gets
+	 * the full request below, which the filesystem handled before masks.
+	 */
+	if (old_ma->has_masks &&
+	    !(fa->flags_valid && ((fa->flags ^ old_ma->flags) &
+				  ~xflags_to_flags(old_ma->fsx_xflags_rw_mask))))
 		return fileattr_set_rmw_to_mask(fa, old_ma);

With it, all six ocfs2 flags set and clear again, and nothing else in my
xfs, ocfs2 and overlayfs checks changes. The cost is in the contract: a
filesystem that sets has_masks must still accept a full, unmasked
request from FS_IOC_SETFLAGS. Every ->fileattr_set() does today, because
has_masks on set is new in this series, but the documentation in 5/5
would need to say so. The other way I can see is to keep the masked
request and pass the unmapped FS_*_FL changes beside it, which needs a
second mask. That seems like more API than the case needs, so I would go
with the fallback.

[1] https://lore.kernel.org/linux-xfs/20261102193533.93690-1-lauri.gates@gmail.com/

Lauri
