Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796067884;
	b=IehnAh57gqZbYs11bayt4PBnwXeIfD2BLZe24rvBfNcde3fSSBDSAeuCawN5PRqtl3KH
	 tGhlz7UXgufE/HiCjuP3fWMwVadfwsFvE5zL64QXeuQGMp4z5PVvBZIj3zE8pqzKak5Wy
	 zmy3UYo2d6xxDCAGAGqrs148shGKv/6y7ja9RRuNEuB0/rEwgSWBfikFOOIL9HauLScTo
	 b43zOkTJK08PYpUMJiiXnQOEXZKelxvl4s5EXNeAUaZqrJdbOroawJRhhMUjoISulzhON
	 AYe1H2bhjrvtMyyOFcGdA1CdXpLRUKcrjHyHRUWxCOl7KynR4l3RpLtCHRfU7swnQdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796067884;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hoUN+hRKKXpkIo4fh2Z5QGa+KntrRVSBHtTCVAa5YjM=;
	b=prLDtYCunq8v90rqIvzCYRT9LqDb4zTBvV67KfLHGEnNsII1NN0R34msn4XnX/8CzAWO
	 gdq8RmHBHSZTE4ICwLRoRja9pNAzsjRcyMG/uYwSl6/p3KGtDPmJzx/y166BUb+XAX8//
	 RnFHdF+QwDpQ6uylfLm/e1nwxnRfmFKy/Y+WydgNRhUybm41eQTRRe340BvzLfGKTuDoc
	 JcLwE7pCntmZgEiiw8LsHYTOSeYoTfaE3fvXOWyQAIcYz1j3BTp2jOGrDUjJSD0TMNTSI
	 YExTx5vZ0wAT2Qn6Ax+odDUty3/PMtEKqauLbnlpYg6tAmjHYKLnNpI7hRdZl8AfcYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="u/ex7EjK";
	arc=none smtp.remote-ip=209.85.208.169
Received: from mail-lj1-f169.google.com (mail-lj1-f169.google.com [209.85.208.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D089E606A337
	for <linux-btrfs@vger.kernel.org>; Mon, 30 Nov 2026 19:44:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D089E606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u/ex7EjK
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-3adfed9a887so100634131fa.3
        for <linux-btrfs@vger.kernel.org>; Mon, 30 Nov 2026 11:44:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796067882; x=1796672682; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hoUN+hRKKXpkIo4fh2Z5QGa+KntrRVSBHtTCVAa5YjM=;
        b=u/ex7EjKM7C1tp695lQ0hQqEx717PbIy4FwKfZp2plMIWCC1x/+klMCtUlSWFC9kuO
         EiBGUTbHrUmAilPLFX54YvvqbAWtxsFBJEPdRNOW8ZZZKHH/q8HpbO6gyqoq5wzbAuUm
         6El3/AmazS5PDFg1n176/BUwRLk2AqN2rLXzOI61gbVOf8YpjPIyVABPQLs9OsDl68m/
         4UaioNJSJ4luxtKzx2e5mw2FrxTttImI72cBx715BXIgt4AOonYOWYa532kvEkMNpEXj
         7yqzsyMfk/9XUZecxzF3tjO8de+M65k62LL0L2VNj+PbWBaqxOspiz41wwTW0pnot1vS
         g98g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796067882; x=1796672682;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hoUN+hRKKXpkIo4fh2Z5QGa+KntrRVSBHtTCVAa5YjM=;
        b=lO8KTxm+tjp0Ghhh3s6ac/sgknMw5FyvxbbvXZ7mnjPCvQSRfcNpymxyA3KoqSqVKh
         kKgHkBlBACncMYDBdth56bYNjm+XkuPafY/p8H9oiGhlz4jlIXAZsTC+ClsZ2qBHL3fz
         k9bv7stmCi1DFf8DTmtkrABU+bm9pR9JVFGpqg2tbGgJgLsDeyIOsHwIbYKfrG/Idr+J
         JJaVpH/Tc2iyhPlAsIwdqH1Ip8rZQK+oETas5CNV2U3517goD6EbfFMPlF4JKbXGsrfh
         xn4Fd54zqJSJ+nVOLzzjBKW3qPEkpJYUIiettT2RrqX30bO1zzg8YW0+ue3Vb/owjV1M
         qJAQ==
X-Forwarded-Encrypted: i=1; AL+hErE3dXpfB8/RyE/7m1E64GbJIalDouwPqi3ugR+Yi9KaxY5R37DbnfqJ8coQ3ToJefflg3tRs3DCwxNp9A==@vger.kernel.org
X-Gm-Message-State: APuU4Z//mtCKHROItn4BkTHU3+/0AWJx96TflqtKYtu8WmNBpHcjvmQJ
	udRVybGq73KHq4wR0NjHGqOx5EJCaFRPxrn+q5SHPSsIKzK76Q0DfOcP
X-Gm-Gg: AZFdTZexs9v914Tm6ZiHZRCKIAb2i1XiflzIuBy/0gEWZhnDoflTZlxt0Q3hDab512Q
	8aLEBCOGjhCD0y5b5xF7riy/lP8v0/jLEhY4/LYAxZqpleDJGWRJBuRNeYF4daQE0pfcmJRrrxH
	FCK4wOC8EYVTj4l1Rx0yzxg7ax6j2NI5c28WpBuII9U5E8see4b8oNAZHVwTvTV7SqoqJkbugP3
	vwtiNYP/tJAXjWj/SfWWe4UXyKUmvP8QO579kMiGamiOmqP+5i/Zp5eFE3AlcQk37pAHh/Kznkk
	/AG1X47PNZ6sKEia1L4V5Dcawye3/FmoAHkvRr6hL0rLS0dGHTec1dTtlj3wB2sFXLMOABQUddX
	oV/MVtz5uMOlVj8XM57Bhl2tQuKqwllhMsiTbZzQGfHc3t6vv+DZhVMqROnft41LQW/6aq8fian
	y+bSkeacX/R4emnDCPz9+dGyBuRkztEzm2fXalhatrjiqnYOjxCRGqMQEffMPiNOj4QHWynz/9P
	II4qGLt00N56tdzsnq76j1DpWNBGkkoP6CFnVK/Xj/+CEw7Cu99pPrZt6o5XlJAch4flOoWowyM
	5M6aELo5Jdbu5tFmCBPVIOTnWP73V+Ro0lXJtU7eJwlOTb4ClzKyVMTcpQvwYIQhZeiyTbZnuVH
	R1LN/9s7j0ruP19udBb4GZQ0plSVL3jfyATa0K1nUj5WIxqRaIfgqkWU4Ziw=
X-Received: by 2002:a2e:a805:0:b0:3aa:f8c7:d10f with SMTP id 38308e7fff4ca-3ae7f8d52a9mr93907481fa.3.1796067881691;
        Mon, 30 Nov 2026 11:44:41 -0800 (PST)
Received: from Lauri-G-Pro-14-M4.intra.lakuz.com (n2vuxegc87delgtevwp-1.v6.elisa-laajakaista.fi. [2001:99a:2ab:bb00:9c18:5f1f:cf38:e609])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3afa4fd8fe9sm40821241fa.2.2026.11.30.11.44.40
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 30 Nov 2026 11:44:41 -0800 (PST)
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
Date: Mon, 30 Nov 2026 21:44:35 +0200
Message-ID: <20261130194435.61572-1-lauri.gates@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <DN8RMUP6F5CI.2KSDF5TMCRO1X@gmail.com>
References: <DN8RMUP6F5CI.2KSDF5TMCRO1X@gmail.com>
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

On Mon, Nov 30, 2026 at 07:43:54PM +0100, koraynilay wrote:
> Hi, can you try with this diff and setting both get_only_masks and
> has_masks to true in ocfs2's code?

Tested. With your diff, FS_IOC_SETFLAGS sets and clears all six ocfs2
flags again, so the may-share series can drop its VFS patch.

One case broke: on a reflinked ocfs2 file, file_setattr() with
AT_FILEATTR_MASKS now fails with EOPNOTSUPP, setting or clearing
NOATIME. fileattr_set_mask_to_rmw() fills the unrequested xflags from
old_ma->fsx_xflags, which then include the read-only may-share bit. That
bit is not in FS_XFLAG_RDONLY_MASK, so it reaches ocfs2_fileattr_set(),
where fileattr_has_fsx() rejects the request.

Could you fold something like this into v4?

--- a/fs/file_attr.c
+++ b/fs/file_attr.c
@@ static int fileattr_set_mask_to_rmw(struct file_kattr *fa,
 	/* RMW filesystems expect to not have any globally read-only flag. */
 	new_xflags &= ~FS_XFLAG_RDONLY_MASK;
+	/* Nor xflags FS_IOC_FSSETXATTR lacks, e.g. MAYSHARE. */
+	new_xflags &= FS_XFLAGS_MASK | FS_XFLAG_PROJID;
 
 	new_flags = xflags_to_flags(new_xflags);

PROJID stays because the code below reads it before stripping it.

With that line added, all my checks pass on xfs, ocfs2, overlayfs
metacopy files and ext4. Tree: v7.4-rc1, v3 1-3, your diff (zero
rw_mask returning -EINVAL as in your tree), the may-share series
without its VFS patch; x86_64 under QEMU.

Thanks,
Lauri
