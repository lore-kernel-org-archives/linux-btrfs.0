Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796160208;
	b=R3bQN1s3YPzWNnQwMXxgbTYJXRQkc/UISN4vSIMm4rUkGL7FvWCDmMAChMcpvQ0Pahi2
	 u4kfrUyXgRsqEeiK/9XpR4/BHsTF1iSexPArPHP8AP6DVIHIiuEYhkAeFc8RIej66u3ad
	 jxKgB4m7jPOLMooeabBAMnjcs4kF6hWyHgtAHtg+JvrC6j8TuMjUgi0HlM/hHRckjG5vv
	 8WGvuFEfu5hvHyI+gogz2eOt07CJVtQ2b4FpS+lYH3jrlPg4CteRwGqpniWrAVHERuuX+
	 HoOTWRht4ZTTsG5lyz+j8mxJG1wI2gkRIdEiwoweFkINE6y9j6J03B1SVtEBLMeYX/w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796160208;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+uJ+PNG+Tf+6/FzgerlnYw/n1RiKfW17DqSKVO76B8k=;
	b=jdSdJMo+C/ayvLcEZD14BrO2BkMgunMzUhBJvKTkstjOlEX2HGtUavAA2vo13Ubfq0Ud
	 74sMI0B+QPiHroncHq35tGQTBiNX9uZ61HEzl4Ikcrx94HEZ271004qHnIqGV7P2aBObn
	 QS8KWx2y54Cd9lrzMl115y/MoeXy7RNPAHral9aAHjZKHy+myX9iIrtD4FCFCRdZHn8r8
	 +NRooaGXzhTgzYgKKHbND4u5wD7KvOim+wO27rDSKHpEJciUz2rSXEBiVQNVMhm2gKz9m
	 F0M6QLiSbAPR8i2MmJbhK/jYLC7OxhZnwBhiN6B9Axd0tlJiN62Jgch111T27ePmdFw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Qnc9NGY/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18D85606A329
	for <linux-btrfs@vger.kernel.org>; Tue,  1 Dec 2026 21:23:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18D85606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qnc9NGY/
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c5198302d38so1263609566b.0
        for <linux-btrfs@vger.kernel.org>; Tue, 01 Dec 2026 13:23:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796160206; cv=none;
        d=google.com; s=arc-20260327;
        b=Ceboduj85aHHdaLgnru488LloBYTP70+/6PZC5rWxvhXyBX7WgwtmpdqVO5YI1O5Fx
         xIFHZvjMS3jxNB42UxNjd2cDQUtssINP1mWM1RNNUBDjLxzY0HLNCCD6Z4MwHIaC+jwg
         kwk140ZALxY6s5gJPikmWaq7vic5OoYb2cOxqeoWXf30qlN0M1kC1daG6FYjr7oUEyah
         ORy8kHtsi5wKofPN0m+hgKi/KT8ogoqZ9IRyUa5aJvWUuvxabWoJE6WzqO69xcKqGCAL
         2DoRs+7jhEw6v5sLTPrgYjiDIp3/0s/zOpLfQimJLJROUn5iPb7d9efpamkEiSNlT9MN
         9YAA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+uJ+PNG+Tf+6/FzgerlnYw/n1RiKfW17DqSKVO76B8k=;
        fh=CDhGUSu2e2xKsBZq6tf0+9jMexQf/xO0lVlvh+9kj7E=;
        b=A6QNRDUaf6squdIKdnLD6eHvEgR99s1IUa86zQHY7/cKDV9rXB5X3gQ42I5SUIwHvh
         h5brgI5F+UWA/HMY233DGtn33OT0TQZwALiuIajbZ+XSssDW/aLzCKKzH3V9+Rw0YB/I
         PzEzhYkRJwpuaF9f3W903Sl9dKr1xfl5v0scfOqr2FB0AxEDRUlFMGziO35lKf3QmKLb
         1MqPr3rtMhUVzk7I0x9ZnGjNBkKYLFuAWrDSFsJw94P713NaxWnARTXF711104QTCw9R
         SuAeYfVuQjQr98Pc5qzSAoetcV4FPR/4auFkijjpJ2SBnP1osNvmgUAvcmIICiS/qxaG
         flzg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796160206; x=1796765006; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+uJ+PNG+Tf+6/FzgerlnYw/n1RiKfW17DqSKVO76B8k=;
        b=Qnc9NGY/4KsX7JaIoGVWwfGhtPtI6D+A7ZWhCx3JI9CG7XP0srl+WfL5tXrxrYlKH+
         G2CmwxvNNlJK+Wox1Y6G6NzEFCpbX+QTZd4zc/oFFRUUa2GJNxz0EhzVvKEeWm4++8/y
         l2Bx42zlqR6+muy79GWXL8j6kc/c3mgWGqIvBIy8VZ7Tjnd7z2LJcFvSrgNGNaEHk+1/
         sqXIL+I5vdOge9jyqCl3teu7IBh1R4Y+3Fa+Ob0Xpjc6b9uVZ3h5Hys9Xf5PBV1+kifJ
         Tuwjoex2sAAc8BCAllbiGVB2uJahx57qaLX27MwfQRL5fDGgFQ5wAgCw/bt+abd3VhtU
         Na6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796160206; x=1796765006;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+uJ+PNG+Tf+6/FzgerlnYw/n1RiKfW17DqSKVO76B8k=;
        b=wr3rOfOKyIajVjrDRB+hlzBSt/TRXyh8g1JZlUq1Jm4kI6RIXfX8qmO9j1bP24XccV
         l2UFQsFYQU1PK9fLbo/ZpcniDDZmucuCo5AIFaRObe10mVyJAemYEAc5XnilvvEu5YSp
         J7I6fXK5MkODhSTyCSv209Mb2lnui0uQK0fBPhQZ3DEVbMlNkvD96d+TAotOfuXv9q64
         3HEpfVbwJ3W5pe0IIeMCriaPbTOp96KjnjRHWAVuBBLoR0+aTQ77CqLyBfMnmv8FwG3W
         ybAwLDWLcdGZwwebgdh1R5+TuwR27RCyBVJREIuYclG4TWd3t9cXRCK7RMBLbzG71j1h
         f5UQ==
X-Forwarded-Encrypted: i=1; AL+hErHg5Cau0/sqyfremsLxVocxbIBPXmC/pL3wbwrIgmvzB8nNUdm/Ev0Ksuxr8Jy+u+2l2MOB+go6zwEFdg==@vger.kernel.org
X-Gm-Message-State: APuU4Z9NsFS9tSUi0as3nxSmxAvvlYxoSfqZaiGgNAVuPu+XOM3CIfbi
	OJ1TcGSfq0q1Ug2ZukIpTzWrsZzAbKWIDlh/1WviVAQ5bEsJSV4UaE+2PYN+9dGVpLChAW0GsWE
	Gs6uP8t5J0neQG+V+HZhlGlBrdrP41bA=
X-Gm-Gg: AZFdTZfPtSrd87kWE8JPKRd2nGoZh/rkICO03E/mcapJ+xbPXrzWf/hZUeFDsAt6fNk
	E18QVt3LEGEzqznX8OnmbtbeSPZzjsPvERPxNx5WlN82iMs9AIqSXHHXwX+7o9yiXlwEWFdkI3s
	mOMn+0eXFl+zcJax/LfGx62z0r+Eh2uOBiY7WmFltGEkJsEj0bF0Huf7G5Gf+f6KnbAkmUNL8BT
	FXqLKyWQW+XTqWk9OU8xEEFOHwW3DTe2q7xRUDvT/KegM+n/Q1EgSy0NFXBrCiBFhY7AUbksVS8
	9RcNi03tLKdYn2TmjRycCJta3knS6+ah5IaBXOi2/NRkkfKz0fmObWFtHIilCZ53dsQunUXq8DA
	UV7/sQ/x0s0yk3krz1/Db2ZdLsebsQ7hHeYyp7ptMhrBka/A4aHybPisKLJF8YlGeShomFRsMKE
	qk75Vo1JWetrROBf0=
X-Received: by 2002:a17:906:9f91:b0:c51:d157:a7f7 with SMTP id
 a640c23a62f3a-c51d157a8bdmr1357398466b.35.1796160206295; Tue, 01 Dec 2026
 13:23:26 -0800 (PST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAOQ4uxg-WYz6zu8LZbVrgBfS7rJx0hMeX9tZkLQ=WnYznjfOkA@mail.gmail.com>
 <20261201204328.30892-1-lauri.gates@gmail.com>
In-Reply-To: <20261201204328.30892-1-lauri.gates@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Tue, 1 Dec 2026 22:23:13 +0100
X-Gm-Features: Aa3M54p-3eWUgJIymu7fsVbYxHWkXNqNLUtOSx2i1LF3T57U_nNCQmSnvI8-Ub4
Message-ID: <CAOQ4uxhoUrfo+3pXk5c5aAEuCLC3HQ-Ca73FQa9r1Nir5YtNyg@mail.gmail.com>
Subject: Re: [PATCH v3 2/5] vfs: add xflags masks to fileattr API
To: Lauri Gates <lauri.gates@gmail.com>
Cc: koraynilay <koray.fra@gmail.com>, Namjae Jeon <linkinjeon@kernel.org>, 
	Hyunchul Lee <hyc.lee@gmail.com>, Jonathan Corbet <corbet@lwn.net>, Eric Biggers <ebiggers@kernel.org>, 
	"Theodore Y . Ts'o" <tytso@mit.edu>, Jaegeuk Kim <jaegeuk@kernel.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, Jan Kara <jack@suse.cz>, 
	Alexander Aring <alex.aring@gmail.com>, "Darrick J . Wong" <djwong@kernel.org>, 
	Andrey Albershteyn <aalbersh@kernel.org>, Miklos Szeredi <miklos@szeredi.hu>, =?UTF-8?Q?Pali_Roh=C3=A1r?= <pali@kernel.org>, 
	Christoph Hellwig <hch@infradead.org>, Dave Chinner <dgc@kernel.org>, linux-btrfs@vger.kernel.org, 
	linux-xfs@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, ntfs@lists.linux.dev, 
	linux-nfs@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-unionfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 9:43=E2=80=AFPM Lauri Gates <lauri.gates@gmail.com> =
wrote:
>
> On Mon, Nov 30, 2026 at 10:04 PM Amir Goldstein wrote:
> > However, a filesystem can only report a new flag after it has opted
> > into masks, so if a new flag requires converting many filesystems,
> > it may not be realistic to maintain the freeze rule.
>
> For writable flags the freeze rule may hold if a filesystem can set
> has_masks without first giving every FS_*_FL flag an xflag. The
> FS_IOC_SETFLAGS fallback from my first mail does that. With it, an
> FS_IOC_SETFLAGS call that changes a flag with no xflag
> (DIRSYNC, NOTAIL, ...) reaches the filesystem as the full
> read-modify-write request it got before masks. Every other set call
> becomes a masked request, as in v3. With the fallback, ocfs2 sets
> has_masks with only its five xflags, and all six of its other
> FS_IOC_SETFLAGS flags still set and clear.
>
> A new writable flag then needs only the masked ->fileattr_set() of each
> filesystem that adds it. That filesystem sees which flags the caller
> named, so it can tell a change from a bit the VFS carried over, which a
> get_only_masks filesystem, fed read-modify-write requests, cannot.
>
> My last mail said get_only_masks lets the may-share series drop the
> fallback. For read-only flags it does; for writable ones the fallback
> still seems needed. Could v4 take the fallback alongside get_only_masks?
> On top of your diff its condition becomes
> "fs_has_masks && !(...)" in fileattr_set_convert().
>
> With both applied and ocfs2 setting has_masks, not get_only_masks, all
> my checks pass, including the six ocfs2 FS_IOC_SETFLAGS flags; without
> the fallback those six fail with EOPNOTSUPP. Tree: v7.4-rc1, v3 1-3,
> your diff (zero rw_mask returning -EINVAL as in your tree), the
> mask_to_rmw line from my last mail, the fallback and the rest of the
> may-share series; x86_64 under QEMU.
>

Not happy to do that now.
This complicates the API contract and works against the end goal
of converting modern filesystems to use only one API flavor.
If we do that I think filesystems will need to declare which flavors
they support (has_masks, has_flags).

We can reconsider that later if the need arises to add a rw xflag
for a filesystem (BTIME?) which has many _FL flags and we decide
it is not worth it to convert them all to xflags.

For now, if the needs of MAYSHARE flag are met I say leave it be.

Thanks,
Amir.
