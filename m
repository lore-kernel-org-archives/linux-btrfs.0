Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796157811;
	b=jeq8mCzhy+X+guaKYKVPYCJmwNBdc4G76uBVDfwKnxH21Zr5lKe3BRKaADpXt3Xe0AWf
	 hI+0lBaeb51MMbCMgCrui+eP8krua/2s6mHLsAmgOqTWLWBPLa3/B6OlNZyXUUyb2M9QQ
	 8Br36WXl86Qx3UoYuDZsttqHbDEcc2WfcWiM9nmUDADgf9opA56TKsymi+jBBND6meD1B
	 rx0hdI68/C/DpfDKuoGrzVhklb6qVCM3J3SevaNRXZKqlKfEkoq6XO/wAKV+u2DsCehMa
	 WnbfwH1MPCsHnAUfai3IWtTAaRocl5dxPvABRetoSaacR7coPUHauwZ2ID6eO6KWEJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796157811;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ljEH4LBSPD8Lyh020yl6N+tZfH7lJcocddmBb8Qn/qU=;
	b=ivZud8fo0xqKLtNI2Wt2BtbA45JXqMSxjZQ5EIPFF0n57euaHpEERqBzqf3GIGCQ5plR
	 DwRM+bauiknSCeSsfH1vE4IOFfHvY70XKqGhVlVSJQ1OVn6PZyovS2wLhbjopNNVN2IwP
	 FkujePBWERuMJVtGykBKMBaIsH/iGS+G71fzLT+Xicw1/w1+srA+su9HzwnZMOuNioFFo
	 13es170c7P3cW3G2yButXBzjQUAm3BslGxC3zCX+wmyszuLaBuyb6K4A/poz3h9mde4xS
	 avjvCPD0N2gZBUmafiIliPnyQwtVTh48K40cmBEbi3kgk2KY1bogczWnyRtz4k5sWfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="LXOg/B8K";
	arc=none smtp.remote-ip=209.85.167.41
Received: from mail-lf1-f41.google.com (mail-lf1-f41.google.com [209.85.167.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 971B2606A325
	for <linux-btrfs@vger.kernel.org>; Tue,  1 Dec 2026 20:43:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 971B2606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LXOg/B8K
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5be3d5927ceso1814045e87.3
        for <linux-btrfs@vger.kernel.org>; Tue, 01 Dec 2026 12:43:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796157810; x=1796762610; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ljEH4LBSPD8Lyh020yl6N+tZfH7lJcocddmBb8Qn/qU=;
        b=LXOg/B8KmEnh9Yk3RsENDVrRSiNZ5vnALY259fefQq06XuWTkpsPcYazucWSg+7prp
         q7kJ4Mz7FIkyHiDfDuzMQ7zIb4oTYs6O7JO3PYlVe4mSTvHzjwkwtuZcJ5CrTfa/DxZr
         1hHBLfgMyvbxtczfuUukaYdxRL47+9jUpx4aunD2Cl8wv+Y0ypbmfB7qYIvCaTjbPOd5
         qSWFT9ECU3XGsHv9ErPACNVYTqXjX1fwsYTfsHhCappXcDrCLxQHsb7HsJZhlA2FK9Ly
         6sP5350TF0F6lw4hrzIkX7OFUonGsXyfFsCUKWW0PUb+38lI/a2sgujoARwPbS2Hok5u
         bZ1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796157810; x=1796762610;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ljEH4LBSPD8Lyh020yl6N+tZfH7lJcocddmBb8Qn/qU=;
        b=XQ7dTKhrqnChO2jC5phvOlz9nnPwBd17rUNbk6pcfjiXkGadhnXlyJh05yiW1DxFR3
         W4QuRts2iRmkQpn1uyW4XUzmb55hGi5OiDXL3dr33y8N3NdOV1/dIYdS1IokEcc8TRHu
         r/09bOQ4UXY7t3ZYBQjiTDwRlbFoQp4Cd5XyB9jARBSipo8FXyu8JPjRHKoxql92cHKY
         X/9kiZdjEZlIkLjfXWEyjXw/WQDbb51e+u5BksdXA+Dltgx22r0qoOMylqxB5gA3cj7F
         xfBsknTaUO1x+4EjbXZ1aZyY/7tZE2HDhTN2JJ+LDBu4h+7MH3H95iyLEIC6sNTEI6kp
         xmzw==
X-Forwarded-Encrypted: i=1; AL+hErGIZ/6LRmEDucRtwAMSgIPN3kN9XzpAHF/Xg7gA3i9nRJ9dhASqp7rn930YSspmx4t2XDzW7jNgcKETkQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z9/mfxvf5d9qxE4b0/3tX7VqK1TiBDkxFYZf+kOtLcLMJotGrp0
	vm5ABp8Tc6CcpSAMjwFg94dU6MrPbV4H9tsxuwS0F0ZHZYSJSqDwMgBA
X-Gm-Gg: AZFdTZeUTQTDU6I/X7I8yhSvY1CJzyf/oMYQUsEbl6VnnaTTOPI6zdnym5drBcHGfj8
	Rd69mWFTUOwGPJd6zHeqhpyfnIzCVCuRzRAR+XFS/fA5WVrSQf61jPK3cD/Ywd7bSqi/9b4uVET
	c7n8ve5OekA1eChz/5JOgJvxRTEXQRxK+IFyWay4/L4hvDQHAiMY4DNLBFezRu9kC0IwMT9F7wt
	bYrv+dHzybYOcwmgqnuslEv29ajpLRnsoAeckP+rRV9jZHxZDZL6ze5ovUFvRAQF66dtpk9jYIt
	uIIyQVRwjMUXgYQWLxMN1FqUg41rtMxIxunu2xYCf9RqG4EM1oVleK2F/sXPnWQu/aj3uAU0PDd
	AuolBjwNXL83LbVL6SPAT4KufbbNQpuXSVSxlB5Yc40MVth79XUlOhWhzSxbnZSTsQdUPK91zWq
	V+gi+iRewIIXinyu2bOQoPF3qJaVd2+OkdJVSeWHWxU8woPCeCwk1xjyjZb5W18Q10emBl1PENj
	txUVFSfamsc7mf5CY9uB1Oe3DwJhHEWvG88t6FO36XYS2A78duEY1abPpHwzbyO32m7/qnfjENh
	iIAsHV1q3k+szhRjzfTvi3JIxWTMsZ6pP2Yt2AD4Ni5JYgjqGMnSi2hhjAiQkDSrNTNYN1V3veo
	o4S3gEO0FJ7DOOxycEVzTDufs1mnNeqrHujEvStlWxmDTtG2Qn3BFAaFf8LrduVl1PXe2LRN9C6
	eaKQ==
X-Received: by 2002:a05:6512:1315:b0:5c1:5974:8a54 with SMTP id 2adb3069b0e04-5c1bc6f6f1bmr10921757e87.5.1796157809565;
        Tue, 01 Dec 2026 12:43:29 -0800 (PST)
Received: from Lauri-G-Pro-14-M4.intra.lakuz.com (n2vuxegclodz2eptmkr-1.v6.elisa-laajakaista.fi. [2001:99a:2ab:bb00:9cc7:5f2e:4be8:a88b])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd064420sm9195357e87.71.2026.12.01.12.43.28
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 01 Dec 2026 12:43:29 -0800 (PST)
From: Lauri Gates <lauri.gates@gmail.com>
To: Amir Goldstein <amir73il@gmail.com>
Cc: koraynilay <koray.fra@gmail.com>,
	Namjae Jeon <linkinjeon@kernel.org>,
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
Date: Tue,  1 Dec 2026 22:43:28 +0200
Message-ID: <20261201204328.30892-1-lauri.gates@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CAOQ4uxg-WYz6zu8LZbVrgBfS7rJx0hMeX9tZkLQ=WnYznjfOkA@mail.gmail.com>
References: <CAOQ4uxg-WYz6zu8LZbVrgBfS7rJx0hMeX9tZkLQ=WnYznjfOkA@mail.gmail.com>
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

On Mon, Nov 30, 2026 at 10:04 PM Amir Goldstein wrote:
> However, a filesystem can only report a new flag after it has opted
> into masks, so if a new flag requires converting many filesystems,
> it may not be realistic to maintain the freeze rule.

For writable flags the freeze rule may hold if a filesystem can set
has_masks without first giving every FS_*_FL flag an xflag. The
FS_IOC_SETFLAGS fallback from my first mail does that. With it, an
FS_IOC_SETFLAGS call that changes a flag with no xflag
(DIRSYNC, NOTAIL, ...) reaches the filesystem as the full
read-modify-write request it got before masks. Every other set call
becomes a masked request, as in v3. With the fallback, ocfs2 sets
has_masks with only its five xflags, and all six of its other
FS_IOC_SETFLAGS flags still set and clear.

A new writable flag then needs only the masked ->fileattr_set() of each
filesystem that adds it. That filesystem sees which flags the caller
named, so it can tell a change from a bit the VFS carried over, which a
get_only_masks filesystem, fed read-modify-write requests, cannot.

My last mail said get_only_masks lets the may-share series drop the
fallback. For read-only flags it does; for writable ones the fallback
still seems needed. Could v4 take the fallback alongside get_only_masks?
On top of your diff its condition becomes
"fs_has_masks && !(...)" in fileattr_set_convert().

With both applied and ocfs2 setting has_masks, not get_only_masks, all
my checks pass, including the six ocfs2 FS_IOC_SETFLAGS flags; without
the fallback those six fail with EOPNOTSUPP. Tree: v7.4-rc1, v3 1-3,
your diff (zero rw_mask returning -EINVAL as in your tree), the
mask_to_rmw line from my last mail, the fallback and the rest of the
may-share series; x86_64 under QEMU.

Thanks,
Lauri
