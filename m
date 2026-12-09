Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796841588;
	b=nr48JUNWfP/1c6HswzMcUyOBJ8uouU8yYp603l/4eMSf1N2f/WpANHJSgMDs5ZrEeW+b
	 a3VA9BBOXBa0OpjxWv1dmndE8189C1P4DhvQzi4b4/aQuXOI8rucpMvKpXfdVbiWtIhZP
	 0OuoHt3+/YSCyEokzFByBdwSPo2E8BeWHR3FHLUquLFY0mf3LKvqderhvkw9anYg2iGgt
	 U3X96GtFKxQHqT0mCVDtCdM9sqQ/VH0BXoWMYgAMipkzgFvusiVKiUrmKQ/ZQMduVGtCq
	 VP+abCg3YO75n6OEsrMmlkXkSEVCtI+3U873DJiCt2y0i05XUhaA8vHdbZd71woXPEw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841588;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=FSDHx5In5lsrmJi3fk0QnyNkUjE9zYUz14PYVv47sjQ=;
	b=t3f4fDoRmxasA3MiykUILbqPwFnIP5e7KjhbTsIG8a++yjEKnVsTQlxWhBojzTgP64cQ
	 v5BPgFCHIerEwB8/OVnDlhmr81Clw2MSnTtkWG9JKnx2Y9PZSmC1CutZJv9AofTCwm21A
	 SeZPpzyv+8ncIzlUeGYN4g6UFACWHdO5PNxZXLT269bjd/yXdm4gguYdg7wmhGaqDR2b9
	 sswl+0OudRieTmHPfhMLN5dmuxV3p31yznWIciEyQYDbCpOtmHTlhDIEgvz5le+vrUVjr
	 CXs/dAJuol6iO/H2HuN4ttrQR9EGlcHrKCoNPtOblgLm9ogFSXZtaQbbB5q3XzboS7g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XKpT04RQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7E2E606A327
	for <linux-btrfs@vger.kernel.org>; Wed,  9 Dec 2026 18:39:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XKpT04RQ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796841588;
	b=O5Qwd8kJgL3/JuSaFFE/tOCJlzkcMYHBGHkE0g5CwaVoB+WybHzTxoTWDNknrecuk4ou
	 tjSlh4ZKemyQrRJao2fzopUZ8ALGZQrsQz4eqwvTBxfRYBpVDPKbxbDQJz7iak1K36yhI
	 bIdcXDEp1/LyjISRGD33TpEsrnaj2NzNjTJTbYsxv4WXV5BHn0w/89eb3nYv7mNBJUB/z
	 BqdARM844ophx9dOEsiaBcVz60Z/AP3Kjmi6BGOCp9uQJaRjPWjGxc0QzmlbUj6AVKaoj
	 +mhC2s9vWc3KCSSCgrHA0/38CBQSRTUY07UIoGP+zH+HqmK6tGKd+e4QOKKx+HjxM0w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796841588;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=FSDHx5In5lsrmJi3fk0QnyNkUjE9zYUz14PYVv47sjQ=;
	b=jtfJHLA3huuHxQ0J4MquowNuQc5FyldQayHEQOvD6CpM8x0tV6K24J08mxwYJrM538vj
	 9Sx9zEo5zSZ7qwflcapReuV8lL+TsVt2OIjcD0nyB6wNWAADyjh7pUUFot0EtvZfOuR41
	 K10KXsXJFIgzW5SIS7Ve0U/oeaZDSnAUS13AH+7QZYSX4avwpD5nzTeONg245o7Yzq5l7
	 iQT2ajRg1sAvz8nVs69BlTpJv3l0kXDhiNDKYrBxE4w2LLzqLZTs1b9dwsYsFlko8pVWl
	 abyBB/VDlVpNXJ+USFCGh7hbpsm7K16BqDT9rmqNR/x4OJHmdjtLobrgDXLNlztGUdQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0D28E1F00A04;
	Wed,  9 Dec 2026 18:39:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796841588;
	bh=FSDHx5In5lsrmJi3fk0QnyNkUjE9zYUz14PYVv47sjQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=XKpT04RQoGVatoZ+jnz1KGwlpdGdFYvPJYoIWUqcXgCbiUamvsJ3sqKCRweSErMAJ
	 g4rsTczDOEo0EaYh0dTW9DWBKVw3NLjeWjB3oa5fSx/eXgKAIN6rYUicauj2X3a0Pk
	 RVdvyvritHEZo+eONHPxbl7vBsYj4re/ePWCqO/N8AxaDoNL2pVvum8EJGoEJFIrNb
	 rclLmsIpXhYsfc3uaLAEsLsBsDp5WTU1oUSYMQBhDh15v9ye7GauwPQCZcw8O2AMrG
	 CyJLDyw66NAvPnfmWAhtsYdnrJBJTG4nqod4Pt7aoQcxPRlQw98muQRUPd2LoNTGVG
	 F9GZkGrxbwYVw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 91E2251B00;
	Wed,  9 Dec 2026 18:39:47 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Wed, 09 Dec 2026 19:39:47 +0100
Subject: [PATCH v6 2/2] btrfs: let COW direct writes start on a compressed
 extent
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261209-btrfs-cow-dio-extent-split-v6-2-8204ecc8509a@proton.me>
References: <20261209-btrfs-cow-dio-extent-split-v6-0-8204ecc8509a@proton.me>
In-Reply-To: <20261209-btrfs-cow-dio-extent-split-v6-0-8204ecc8509a@proton.me>
To: linux-btrfs@vger.kernel.org
Cc: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>, 
 Qu Wenruo <wqu@suse.com>, Filipe Manana <fdmanana@suse.com>, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1982;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=m//e1ykrm8roi9AuXmWhx89dJUx/dgpqVeJPMegKBb8=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmzJBUVsi78tForumB2h8krwteZcWQ9Jy1jOonlu36bdi
 TRgbNTtKGVhEONikBVTZOn4fyPEJ+Tbp2VxWn0wc1iZQIYwcHEKwESsyxn+2TREf7jLrm/zOGKd
 gn3U9CTPdJbos9lLHjl9/Rh7pqHEg+GfXVtKFLdtMotCspD/stxtR4qMf6UGpuxMiTjVMdNyZQ8
 DAA==
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

btrfs_dio_iomap_begin() falls back to buffered IO when the range starts
on a compressed extent, because a read has to decompress the whole
extent. A COW write does not read the old extent. It gets a new one, and
the compressed extent is split as for a buffered write. A direct write
that starts on an uncompressed extent already goes on across
the compressed extents after it, so only the extent where the write
starts decides whether it falls back.

Fall back on a compressed extent only for reads and for writes without
a data space reservation, which have to be NOCOW and cannot write into
a compressed extent.

Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/btrfs/direct-io.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/fs/btrfs/direct-io.c b/fs/btrfs/direct-io.c
index fa5b84cac78..14fefb08a55 100644
--- a/fs/btrfs/direct-io.c
+++ b/fs/btrfs/direct-io.c
@@ -553,13 +553,17 @@ static int btrfs_dio_iomap_begin(struct inode *inode, loff_t start,
 	 *
 	 * For COMPRESSED we _have_ to read the entire extent in so we can
 	 * decompress it, so there will be buffering required no matter what we
-	 * do, so go ahead and fallback to buffered.
+	 * do, so go ahead and fallback to buffered. A write with data space
+	 * reserved does not read the extent: it can not be NOCOW, so it gets
+	 * a new extent, and only a write without the reservation falls back.
 	 *
 	 * We return -ENOTBLK because that's what makes DIO go ahead and go back
 	 * to buffered IO.  Don't blame me, this is the price we pay for using
 	 * the generic code.
 	 */
-	if (btrfs_extent_map_is_compressed(em) || em->disk_bytenr == EXTENT_MAP_INLINE) {
+	if (em->disk_bytenr == EXTENT_MAP_INLINE ||
+	    (btrfs_extent_map_is_compressed(em) &&
+	     !(write && dio_data->data_space_reserved))) {
 		btrfs_free_extent_map(em);
 		/*
 		 * If we are in a NOWAIT context, return -EAGAIN in order to

-- 
2.56.1


