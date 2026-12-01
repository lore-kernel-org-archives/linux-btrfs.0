Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.161
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796130865;
	b=l3bPqcGWkk6bWddGQjQyNbsl3N1ihkErm+ro4cJVFptzKXu+HqU4LMZtsvs1m88biifL
	 X/qC32pffXlwG6z3SffFZyGKW0WM7h7wl02Zso10TxMB6BDsoeWpHs0djrMD5Xxftplwi
	 nbfloxBm7lDHUHcusgLMTI3fVClS5YII+t9EhD9qHIdNrHBPhmpux4EPvI6UR2WFC+VKQ
	 06JiIz20hCIkBhSj/JbgEjBQszaWP7K8wFsYhP5/KZFKwmyGfUFzgTMart+1LJ7IQSK0s
	 u5VrspMx75sVrE3OLjQojZa9g4BiFu8BCEi/n2Pqyyyyo7Yjh8MxvFpaarOT7Bi76aQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796130865;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Rspamd-Queue-Id;
	bh=mI8U/5sg10WK3VlRlNhpfxLuDm6vxZuuW0W6FtbvRJw=;
	b=MyFk/5irvOrA7JCRvywHTRLB9cscILbNCwK4Q7+nMSsoz0o/5l9OEimytSxk2qEUT1kt
	 zXPrJgD2bL1ejQLQQPTFfOl7/jMleN1mn3SqRAs2XEGzturLPBkiwVeSu38KZlsRSzbDp
	 9pNK9XooF6wbF5w39e4SkIH23n3Z/shyzqT/dxgyVt63dnxClGLHIiZSCAEOgeMuDuk7M
	 KVlqZLtmIEwneNs/Ie1iULm9z7h6QA66jscm0fs4AI+AyiG5eM6LZo3M5BR7qmtnPXT6z
	 CWt8qtH0+vor5ddffVphy6jE+0B0Yty+cxEDn4LzypmllFnS4jrZQY+ACB8G/CY9WxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=listout.xyz;
	spf=pass smtp.mailfrom=listout.xyz;
	arc=none smtp.remote-ip=80.241.56.161
Received: from mout-p-103.mailbox.org (mout-p-103.mailbox.org [80.241.56.161])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D5ED606A32D;
	Tue,  1 Dec 2026 13:14:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D5ED606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=listout.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=listout.xyz
Received: from smtp102.mailbox.org (smtp102.mailbox.org [IPv6:2001:67c:2050:b231:465::102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-103.mailbox.org (Postfix) with ESMTPS id 4jf1Z43fT3zKnxN;
	Tue, 01 Dec 2026 14:14:20 +0100 (CET)
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of listout@listout.xyz designates 2001:67c:2050:b231:465::102 as permitted sender) smtp.mailfrom=listout@listout.xyz
From: listout@listout.xyz
To: quwenruo.btrfs@gmx.com
Cc: dsterba@suse.com,
	linux-btrfs@vger.kernel.org,
	clm@fb.com,
	mason@kernel.org,
	linux-kernel@vger.kernel.org,
	syzkaller-bugs@googlegroups.com,
	syzbot+d6f123d4060990f0f3ff@syzkaller.appspotmail.com
Subject: Re: [PATCH] btrfs: don't invalidate beyond-EOF folios without private in extent_writepage()
Date: Tue,  1 Dec 2026 18:44:10 +0530
Message-ID: <20261201131410.2434793-1-listout@listout.xyz>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <38aa11f8-b9c2-4f3e-a7fb-ac385cee42ce@gmx.com>
References: <6ab2d179.e8212013.2d060.0001.GAE@google.com> <20261130182637.468143-1-listout@listout.xyz> <38aa11f8-b9c2-4f3e-a7fb-ac385cee42ce@gmx.com>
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
X-Rspamd-Queue-Id: 4jf1Z43fT3zKnxN

On 2026/12/1 Qu Wenruo wrote:
> Mind to explain this a little more? On exact which path the folio's
> private is cleared?
>
> Better with a calltrace showing the situation.

Unfortunately the console log doesn't show where private was dropped, and
syzbot has no reproducer, so I can't give you a trace from the actual
crash. From code reading, a pinned folio can lose its private but stay in
the page cache in two ways:

1) Partial invalidation in btrfs itself. For a range smaller than the
   whole folio, btrfs_invalidate_folio() calls btrfs_release_folio(),
   which only checks dirty/writeback:

   truncate_pagecache()
     truncate_inode_pages_range()
       truncate_inode_partial_folio()
         folio_invalidate(folio, offset, length)
           btrfs_invalidate_folio()
             btrfs_release_folio()
               __btrfs_release_folio()
                 clear_folio_extent_mapped()
         folio_split_or_unmap()
           folio_split()   <- fails, folio pinned by an in-flight O_DIRECT read

2) Any failed large folio split. __folio_freeze_split_file() calls
   filemap_release_folio() before folio_ref_freeze(), with no pin check,
   so a split failing on a pinned folio leaves it without private
   (reachable from truncate and from migration).

When the O_DIRECT read completes, bio_release_pages() -> folio_mark_dirty()
-> btrfs_data_dirty_folio() re-dirties the folio. If it's beyond EOF by
then, nothing is attached and we get the reported crash. If it straddles
EOF, btrfs_subpage_set_fixup_dirty() would dereference the NULL private
instead.

> Can we fix the bug by ensuring even filemap folios beyond EOF will have
> proper private set?

Agreed, that's better. For v2 I'm thinking of making btrfs_release_folio()
refuse to release while folio_maybe_dma_pinned(), so any folio that can
still be re-dirtied without btrfs knowing keeps its private. That covers
both paths above.

The remaining case is the full invalidation extent_writepage() does on
beyond-EOF folios, which clears private unconditionally while the folio
may stay in the page cache until truncate removes it. Would you prefer
to skip that invalidation for pinned folios, or to re-attach private
there before invalidating?

Thanks,
Brahmajit
