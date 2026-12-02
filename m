Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796182504;
	b=HgviTXHAaZAEmRy6vosxovJp5QB7u9or7SNKpnGmccMnODZa551YVTJscS2Ny5vayyGI
	 UUnDx67szPUxzrJc31TOjh1oSFKkuDIAj+S5nk6TxD0r9UWVS73W+USJhXJojIRU8utLq
	 huVKHjuosrL2lREuCyB3u2hUkWjB4NtySu+N7DUzipYtKuG+ZfCtPrkLbIzykFvtsb9yi
	 iQajieBVKvDD/U8sshd3ZBX3PuFK6XLbhIw4j8mKitT8a3bWMBuni//Ryt5zY957CXy0t
	 ABxaspPqBvc5QkIAKoLs0frOsTHRXBvyaP1A+YoW7rewQ4khkX12d+kX5gV1xhZw0dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796182504;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Rspamd-Queue-Id;
	bh=K2kIjXX+3TlXvJlnIDQk1hRb9cybMLPaY4XSLnvr3m4=;
	b=cLhN4b4w6hW2CUl05ybiOVED/JIVKRoUrVWKgGGTJ9r7bFnMy0xJNMXoIbm5Mqf54H76
	 qSQQGyh8hLdEp1RDLiVCa5WfGfRd6DOpSM/hfOXqmRixyD2liW0D/xho6oPB8SZI557c0
	 WU4MqygA+tKpDtckVar8r05Fe4mjKoIobHK2vUv6GDdOrmfMZYqM3YjZU3xUDDrUoSPx6
	 PHvVZLijszRvGzQcJnkirU9IhoQxQJLU8Ce6mX/3qGE1UFCrTPvAmFS7q8f/6erkUKQp4
	 1Qg3OHHXS/DVTn+u8C6gHu4knYyu7dORap2vbH7do5xua8rZbboc3w3Enb6z6XOJf2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=listout.xyz;
	spf=pass smtp.mailfrom=listout.xyz;
	arc=none smtp.remote-ip=80.241.56.172
Received: from mout-p-202.mailbox.org (mout-p-202.mailbox.org [80.241.56.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60D79606A31A;
	Wed,  2 Dec 2026 03:35:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60D79606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=listout.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=listout.xyz
Received: from smtp102.mailbox.org (smtp102.mailbox.org [IPv6:2001:67c:2050:b231:465::102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-202.mailbox.org (Postfix) with ESMTPS id 4jfNg74fCSzMlhg;
	Wed, 02 Dec 2026 04:34:59 +0100 (CET)
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of listout@listout.xyz designates 2001:67c:2050:b231:465::102 as permitted sender) smtp.mailfrom=listout@listout.xyz
From: Brahmajit Das <listout@listout.xyz>
To: quwenruo.btrfs@gmx.com
Cc: dsterba@suse.com,
	linux-btrfs@vger.kernel.org,
	clm@fb.com,
	mason@kernel.org,
	linux-kernel@vger.kernel.org,
	syzkaller-bugs@googlegroups.com,
	syzbot+d6f123d4060990f0f3ff@syzkaller.appspotmail.com
Subject: Re: [PATCH] btrfs: don't invalidate beyond-EOF folios without private in extent_writepage()
Date: Wed,  2 Dec 2026 09:04:38 +0530
Message-ID: <20261202033438.4123317-1-listout@listout.xyz>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <fdcf86b0-4003-4f9b-a0fb-b02b1d11f441@gmx.com>
References: <6ab2d179.e8212013.2d060.0001.GAE@google.com> <20261130182637.468143-1-listout@listout.xyz> <38aa11f8-b9c2-4f3e-a7fb-ac385cee42ce@gmx.com> <20261201131410.2434793-1-listout@listout.xyz> <fdcf86b0-4003-4f9b-a0fb-b02b1d11f441@gmx.com>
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
X-Rspamd-Queue-Id: 4jfNg74fCSzMlhg

On 2026/12/2 Qu Wenruo wrote:
>> Agreed, that's better. For v2 I'm thinking of making btrfs_release_folio()
>> refuse to release while folio_maybe_dma_pinned(),
>
> Would that race? E.g. at the time of btrfs_release_folio(), the folio is
> not yet pinned, but after the check, GUP pinned the folio, resulting the
> same folio private cleared problem.

I don't think a new pin can cause it. btrfs_release_folio() only
releases a locked, clean folio. A clean folio of a shared mapping has
all its PTEs write-protected (folio_mkclean() at writeback), so a new
FOLL_WRITE pin, the only kind that re-dirties the folio when released,
has to take the write fault -> btrfs_page_mkwrite(), which locks the
folio and does set_folio_extent_mapped() before the pin completes.
GUP-fast doesn't bypass this either, since it requires
pte_access_permitted(pte, FOLL_WRITE).

The real gap is that folio_maybe_dma_pinned() only catches FOLL_PIN.
Legacy get_user_pages() + set_page_dirty_lock() users would still
re-dirty a folio after its private was released. So I agree the check
isn't enough on its own.

> I'm wondering if we can re-attach the private structure during
> btrfs_data_dirty_folio() to close the loop?

That looks more complete to me: it covers FOLL_GET users and the
beyond-EOF folio invalidated by extent_writepage(). Some constraints
I see:

- ->dirty_folio() can't fail and may be called in atomic context, so
  the allocation has to be GFP_NOWAIT. (For the PTE lock caller the
  folio is already dirty, so private should already be there.)

- btrfs_alloc_folio_state() returns zeroed bitmaps, so for an uptodate
  folio we'd need to fill the uptodate bitmap before marking blocks
  dirty/fixup.

- If the allocation fails we still need a fallback. Writeback can
  sleep, so I'd make extent_writepage() attach private with GFP_NOFS
  before the beyond-EOF check, so btrfs_invalidate_folio() always sees
  it there.

So for v2 I plan to:
1) attach private in btrfs_data_dirty_folio() if missing, including
   for folios beyond EOF;
2) attach private in extent_writepage() before the EOF check as the
   fallback, instead of skipping folio_invalidate() as v1 did.

Does that sound reasonable? For the in-EOF case with a failed
allocation, I'm not sure how best to record the fixup without the
bitmap. Treating the whole folio as needing fixup would be simplest,
if you're fine with that.

Thanks,
Brahmajit
