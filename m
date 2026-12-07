Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796633258;
	b=ss8X35MJyFT1+VTEHtaf3imu1O9vc9DSbeXl2fZOeHpZhl5Z1gOfuU7ZyJipD9hYGfAl
	 EOrhOc15nYmQzsinzLzIq9pfLEiXfEh9O0/40r7EN0YyG1Xjjma3ZnEBkuyutkr1CEz8M
	 U3ziAZ3YAk6DdQjTdzqce5XgSUiFSehDgsiSNNkDALPr5lOgGtuvfolQmCN7QUULnz0rj
	 hm3aBqhdXO7QjcQeC60U20wZxQuoR4QylKpLq4IHRUD/bKrY1uJzeTttJuZYuIYMu2hkb
	 tDxMhhOMk9guHmCXXxv1BA1qIyOv8E2uchwvE9cLxT5zzDKFyJwgNKUnWEO+D2RR3IA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633258;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=IW+wrJyBSRTIqJtShc3QOu4G65AU4yTV9VvzDBYInqU=;
	b=hUmWo23/WjZg7MlSU6Mo+1CtRjzIA29Fmy1zkS4SIumsBysCU2AbQnD4bgbhFxsUJenH
	 4bvASq7ccTX2ddTF3MUltNU7h0fnWcER+O8fFprSAvPcsSVRbhnC2QMkLV3Ne25W9oB2n
	 SxQEtAQktHL3kKnrsqBM6s0HCDeb6REX/hoNjZxBYUmojVvWzx7xvxY2IIP3OZYx57017
	 tfadYd+nNnig/9TVadMFTcmCjLHdr9bqII6b1JPCS5G+bpvTiNcfbS8iIc82GviqH+Lak
	 wXT+WXdeZTMnqM/vOVa2yg+5R/r4+btdpuJfU+nC92SIerLik/ytzHrJaRGdyJcQqfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=PKXIIAdB;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DACCB606A31D;
	Mon,  7 Dec 2026 08:47:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DACCB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=PKXIIAdB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=IW
	+wrJyBSRTIqJtShc3QOu4G65AU4yTV9VvzDBYInqU=; b=PKXIIAdBB60p8Ox6dn
	mLk8mMGK75Itw0KtX5vPjOPzR1nyqiYUjrUsuBXVB7+ntcSe2S/RvEElkGooimdQ
	92xyfvcpQVbaYq6pBhlH+JIgxEfqMr7Yf70tPMsDyi1oGjjySYIki6ax1XfgyrGk
	2PD8hy03NPuzT8/3sR28fiZF8=
Received: from localhost.localdomain (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgCX+TWHchZr3KwVKg--.21949S2;
	Mon, 07 Dec 2026 16:47:04 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Johannes Thumshirn <johannes.thumshirn@wdc.com>,
	David Sterba <dsterba@suse.com>,
	Chris Mason <mason@kernel.org>
Cc: Naohiro Aota <naohiro.aota@wdc.com>,
	Christoph Hellwig <hch@lst.de>,
	linux-btrfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 1/2] btrfs: clear BTRFS_ORDERED_TRUNCATED on non-truncated split head
Date: Mon,  7 Dec 2026 16:47:02 +0800
Message-ID: <20261207084702.10238-1-zihengw03@163.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <9c8816c8-fcbd-4d1d-b78d-93c17bdb0d9d@wdc.com>
References: <20261205071730.77541-1-zihengw03@163.com> <20261205071730.77541-2-zihengw03@163.com> <9c8816c8-fcbd-4d1d-b78d-93c17bdb0d9d@wdc.com>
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
X-CM-TRANSID:PigvCgCX+TWHchZr3KwVKg--.21949S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7trWxKrWUtFyfWrWUtw1UJrb_yoW8KFW5pr
	1akrWftF48Jw1kKr4qv3WrJr1fK3Z7AF17AFy5Krn5Za45Ar1jyFyIkrWFk3y7XrykZF42
	qr1qqFZFqr1DJaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jOJ5rUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7ggfb2sWcojVlAAA3Q

On Mon, Dec 07, 2026 at 09:06:43AM +0100, Johannes Thumshirn wrote:
> On 05.12.26 08:17, Ziheng Wei wrote:
> > When ordered->truncated_len > len, the split-off head [file_offset,
> > file_offset + len) is completely before the truncation offset, yet
> > BTRFS_ORDERED_TRUNCATED was left set on new with new->truncated_len
> > still equal to (u64)-1.
>
> This paragraph doesn't parse in my head sorry. Maybe s/completely/completed?

I meant the byte range, not completion.  When ordered->truncated_len > len,
the truncation point lies after the split point:

  |<---------------------- num_bytes ---------------------->|
  |<------- len ------->|<-------- num_bytes - len -------->|
  |<------------ truncated_len ------------>|<-- truncated ->|
  ^                     ^                   ^
  file_offset      split point       truncation point

Thus, the split-off head new covers [file_offset, file_offset + len) and
lies entirely before the truncation point; only the remaining tail ordered
is truncated.

However, alloc_ordered_extent() initializes new->truncated_len to (u64)-1,
and new inherits BTRFS_ORDERED_TRUNCATED from ordered->flags.  On the
normal COW completion path, insert_ordered_extent_file_extent() then uses
(u64)-1 as the file extent item's num_bytes.  The extent-map cleanup also
sets logical_len to (u64)-1, resulting in:

  unwritten_start = file_offset + (u64)-1
                  = file_offset - 1 (mod 2^64)

So this is not merely a stale flag: both the file extent length and the
extent-map cleanup range are computed from the uninitialized sentinel
value.

The ordered->truncated_len == len case is separate: the else branch sets
new->truncated_len = len and keeps BTRFS_ORDERED_TRUNCATED set, so the
cleanup computes unwritten_start = start + len = end + 1.  We directly
hit this case in QEMU while testing patch 2/2:

  WARNING: fs/btrfs/extent_map.c:820 at btrfs_drop_extent_map_range+0xbb9/0x14c0
  RDX: 0000000000000fff RSI: 0000000000001000 RDI: ffff8880063324d8
  Call Trace:
   <TASK>
   btrfs_finish_one_ordered+0x554/0x1d90
   btrfs_finish_ordered_zoned+0x298/0x970
   btrfs_finish_ordered_io+0x10c/0x150
   btrfs_work_helper+0x175/0xcd0

Here RSI is start (0x1000) and RDX is the inclusive end (0xfff), matching
unwritten_start == end + 1.

I'm happy to send a v3 with this clarified explanation and trace in
patch 1/2's commit message if you prefer.

