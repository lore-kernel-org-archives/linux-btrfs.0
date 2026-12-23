Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797985988;
	b=MaQ2I3Gdz/gVqQZbI9z7MV6WL/wtdahngBg5TFUw7OEb2TsmaI4Q/kDODbvOmwYtwFdF
	 Me/idhL/dCGyHI3uUnKIdH3d/YsVcTP+SDB6JXyc5agSKwZoqwdPl/gM4w6a4MKcWdIz/
	 FkdOba/jh0+KqMvCXhEBvATWA2wJlyjujZ9zrxjb4NaEd4qRZ4pFf8Y2g0iDKNOTeIJ1Q
	 PduwDjNAjFbbr9jPsP1mJRjlYj8gQ+CBCWToFm65E8wXwY+L2awzeIPTSN48lxxZqwefy
	 igKvYS2L6v4Ba32Y9jtP2DFffJDETckdvWZnakh3h9lqfTHB0WGVtYBmB5AOZ8X8yWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985988;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:In-Reply-To:References;
	bh=x92bQKgOnda1b1INRUns4rAPN7WGKw1kHenNyKeeGqU=;
	b=3bpCNAAdA2YYrYC4U48/c0N+qYKKIHpqft1A0UyMNUMkBwksPr+3OzKP24GKj20VzFu6
	 9z3VXKZt46418zG/9nvjmyMopacMdsCZ8ParJT4AiEwsga0HAl+4TfL9X/uapHzBlZJ8V
	 TqhgfV9mt7uwEVFS3UwzImf/wEBtE06mZR7bOEz4Imw2YixuoNHwBNTrskzS/lQf2ltwk
	 s4a8si3khn0lVoHwCP1pIJJVJ85e5jIUd4ELojRfN2QjnREN0fakPqCq6h5tsKezhrpac
	 9/PFVViXAkGVJJKfVy6RYVwXpdDqVZFULT5SfZSA2i7Ss+LvCdsZvKW0ESQ6ppprFzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ilJBtSi3;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54801606A336
	for <linux-btrfs@vger.kernel.org>; Wed, 23 Dec 2026 00:33:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54801606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ilJBtSi3
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b5ffcf1681so1857209c88.1
        for <linux-btrfs@vger.kernel.org>; Tue, 22 Dec 2026 16:33:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797985987; x=1798590787; darn=vger.kernel.org;
        h=references:in-reply-to:mime-version:content-transfer-encoding
         :content-type:message-id:date:subject:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=x92bQKgOnda1b1INRUns4rAPN7WGKw1kHenNyKeeGqU=;
        b=ilJBtSi3a5he19RNz6Z3hiFV/dtFxWPj1QH7w//t2MiB+z7/ea4kqFtBP88JsBODZw
         idl8mc/aWF88vSRc10Rffq1AQfYG7wOvYu6tZ8A5DOygzV8b7dbk98KYq/wZATHfrjrt
         8koMvVIrwvgJAsvwrJ7CQc5Xb20yeDPQHiZejY5zDd8xLCD/qVhg56AQMRHWzPcCDKVp
         A0BEy126rGOBPxdbtwUopWG3bRG+QW1CDdr0jUxJtMEcefUEJm/P3MREr/LuLTby1tnr
         EUj9e9kiLWejm3nl7lokfsWdxwEqpmM51qpSbUcc6lCsYVQvUnXNJblUdIZCrDoFH34T
         QDug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797985987; x=1798590787;
        h=references:in-reply-to:mime-version:content-transfer-encoding
         :content-type:message-id:date:subject:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x92bQKgOnda1b1INRUns4rAPN7WGKw1kHenNyKeeGqU=;
        b=z1z5BDe8lEoZzDRi0WF6NcgnIS+iPaQZQiv/JzZuop24Z9E3z1x/T5K/s79CJFyJll
         KYuYuwmx4EHeg7Wtio5H+k2l/kt3k07LGIOjB3+mCYv2DbdMXc7EpNZinsUQa0cwfRWK
         Q2LcYCgzioZ4cz8M8YtzbwZFo+S0IYUax4POCV0jKQvTrY+jGa6d+WhL27lhEfp4+XPv
         M/yK8CKrE1ZjkjngbMAWLTC58BWd9lKvoBE+7ktNP05f75sqWkOAV33LTykvxYGVdKmp
         L1GYa2Kw1AVzjkXF6gPeCp9oDe8CF+aHGETQRbLbQ42kyE2Ye8fMEIc7wnFTbHdLHEAP
         +Vfw==
X-Forwarded-Encrypted: i=1; AL+hErGdFJ758vnCxtatftRd7X0LKFKPsRYLSkAc4dMzJ+4Z35qUiThdknYrWImQwjxrSoYR4DFUCT5AH5uW3Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uEcr4zCKJ+qsyqgsF3ol/dilML3rQDL+oTb8eoQ7FpF1Mo+WEfM
	8XCJMsQtvfAC8UW22PjIehW9aOBuJf1yva5q4h8OxD6IzZkzUbL6eXem
X-Gm-Gg: AZFdTZfpQsf+xIu5zeHCjvgB9zt1FVqdhvwrcglZkGhU5wRorPhTakBt9Es9/kUoPYz
	Kr+D5dF7vvPUGnJcBbC4YUSxaxpiM1bSJeAJ1iJ8ZBzY5QHCJgrKN7OaYfOM/zfTorc5nrjkWea
	LuwZyDnYuSdkRYOkrFjDhq3X+FMMv82Oh79NThS8vzS4vsh4Og6tCd1T+BLGX85ZlrdNq2u7W9N
	qn6vT7lDV3aJxydaKiuIMxYvBvI0xoRzlj9lHMDwy1/XWqt+QzPPVZp2e2RF0taPwMJOvqYNYAZ
	y5UjFekJU/lD8Y+0Q/JaDg+jww1mHlgntg27vgXXJqpLa0wUNuH+dV/UWS3fSAJG056wb3os44O
	rg8bRPbxxFmrv5oJf4hGPEkqmZZuPjQiA7pEOlKLOPostYai1YxYBmW1o+yeJh19H3fjryU2zJ+
	S06qEzxoYduex9zFc5ThOsApHcoe2Ed16YcGv/TtTR9eAv0pmV0rqSJV5kJz9g8Q+pTWaJGs8x2
	GfQh61GKchmXkWBYgeKH51bXNFNmq3scSL3lho0aR+CauBtVFWk11fw0p7PAC1NcZcuV+dpeYw+
	h/UciHT05L9jxPmtdEN3HhXvf/iEUkOpDPi7JEgt3KIOe+HTSY0shw==
X-Received: by 2002:a05:7022:b19b:20b0:1c5:d0d1:4e41 with SMTP id a92af1059eb24-1c9b96d2a87mr3228428c88.20.1797985987181;
        Tue, 22 Dec 2026 16:33:07 -0800 (PST)
Received: from [127.0.1.1] ([137.132.219.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb451f9sm36794757c88.7.2026.12.22.16.33.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 16:33:06 -0800 (PST)
From: Yeqi Fu <tombox1337@gmail.com>
To: Chris Mason <clm@fb.com>, David Sterba <dsterba@suse.com>,
 linux-btrfs@vger.kernel.org, linux-kernel@vger.kernel.org
Subject:
 [PATCH 2/2] btrfs: update mtime and ctime on equal-length pathname truncate()
Date: Wed, 23 Dec 2026 08:32:51 +0800
Message-ID: <179798597157.477337.10115025587100857201@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <179798597148.477337.2652574015069209074@gmail.com>
References: <179798597148.477337.2652574015069209074@gmail.com>

Calling truncate(path, size) with size equal to the file's current
length leaves st_mtime and st_ctime unchanged on Btrfs, whereas
ftruncate(fd, size), size-changing truncate(), and ext4 update both
timestamps. Under POSIX.1-2024, successful truncate() on a regular file
must mark st_ctime and st_mtime for update regardless of whether the
size changes.

In btrfs_setsize(), update st_ctime and st_mtime whenever neither
ATTR_CTIME nor ATTR_MTIME was passed by the VFS (the pathname
vfs_truncate() case), independent of whether newsize != oldsize, while
continuing to increment iversion only when the size actually changes.

Signed-off-by: Yeqi Fu <tombox1337@gmail.com>
---
diff --git a/fs/btrfs/inode.c b/fs/btrfs/inode.c
index 9e3dea6..eee4d18 100644
--- a/fs/btrfs/inode.c
+++ b/fs/btrfs/inode.c
@@ -5386,19 +5386,12 @@ static int btrfs_setsize(struct inode *inode, struct iattr *attr)
 	int mask = attr->ia_valid;
 	int ret;
 
-	/*
-	 * The regular truncate() case without ATTR_CTIME and ATTR_MTIME is a
-	 * special case where we need to update the times despite not having
-	 * these flags set.  For all other operations the VFS set these flags
-	 * explicitly if it wants a timestamp update.
-	 */
-	if (newsize != oldsize) {
+	if (newsize != oldsize)
 		inode_inc_iversion(inode);
-		if (!(mask & (ATTR_CTIME | ATTR_MTIME))) {
-			inode_set_mtime_to_ts(inode,
-					      inode_set_ctime_current(inode));
-		}
-	}
+
+	/* Pathname truncate leaves the timestamp flags to the filesystem. */
+	if (!(mask & (ATTR_CTIME | ATTR_MTIME)))
+		inode_set_mtime_to_ts(inode, inode_set_ctime_current(inode));
 
 	if (newsize > oldsize) {
 		/*

base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
