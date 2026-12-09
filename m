Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796841588;
	b=XfTIOAwz9LAMNu2dE3ftBiF9keuNJzc9XeDbni8AtAJoR4Sc5o3MMA7NyETAMGZC97LQ
	 p3WU2swQUhsi7OQDsBl2zyqCQedGJFn/7szkzO3W6LX6RIfN6envcR71z1ddzQsvIK0YA
	 DH7bbsuH+gPr8e3EDlwv8xlgXqadxkvvdPB1NURQeWHjZWmT4HfY3CXGW5pwmZdzQqglY
	 rXLfUJI1AUiFWxUsylLzFiaGwMH1/AqJ9Qyjd8fjQP7Jle7HV0RrEHJTlie6WsSzHjCNW
	 Hg9UcwZWIrC4Mn3+TdMtD87/nsgzt0BTwrTxrS66OdJsf0GiSLGQW5J8J5c37qNjMBg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841588;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=WlU9nHQsHdebdZAfXYXUcuplXA02yvdJD8efS/uMTaQ=;
	b=x7H6zDuY0O+SFMHiwan6DmZY3vO57cTbmoVYz3WWO/bEwyWGq/h58t/0uGMDHsLPHFPr
	 rZ3lJV38J1zoGSqO5MSg3uX8zoZLUTwi7I5dEmKU11V9dTtl5hEa+7jkKyx06eV1LM3Ht
	 oMJ/lk+sNJUzKD43fGROsxLMyYdZo9xIzPZ6/n/K/8jlXmvrKp6ChOcDbX9pUWsiTbGP8
	 oUf7ocEc9AySTrmdvosposZgNF2Tu1xxSqeIR1mQyk/3DntuJFfAE4h11khqTSZVm+dQb
	 QohtcERcLWMFigI7hu7OJKtdb0FpT3xR5ebSzCsuZ7IeGDQkKN4fMLduIy2ZnBaQ4sg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="J0/gnfK4";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94D1A606A31A;
	Wed,  9 Dec 2026 18:39:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J0/gnfK4
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796841588;
	b=g6jFiz+DUZB00rOno8j7v8lscHxQxSFcbw5xEYrYKJPtgvj+XaOG7bwoxCO58H9kfDdr
	 Yo1PqDJdxrq+i/ivc5DilngmEkwbSY1ZU6k0kd+tt5pU9TXce0z1b4LiC6R3Lay5bppMu
	 KP4npiQFAhMhCjZG4Xp3VKwR/ztAiG6r17O1Mbr5/gbVP3yecl27Nc5LkUVbE+AHBDdYI
	 /yu1ZBxmvAINgYOyeyoxC3cZ7B1NeBGTxVQcsH4OikumG1nDpMJypBiyS71cHXRC97Pzy
	 EVPdDbh3TQJrYyoq2dJ4g/WQQ+T9CDjs3W3MuRGl9flE5rVJVUJNEnWnmkWJNjtwXVw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796841588;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=WlU9nHQsHdebdZAfXYXUcuplXA02yvdJD8efS/uMTaQ=;
	b=XM/7jug97JkZ0rMyIRYCxUgYNR7TgQdyVSzQTRJ3AFXBtmWouYAPWo4G30fJKWNs3DCG
	 f0BdtolNg+c+v4M276ec2Tn1JNCy2fdjCC3nyKw7gk1XxmPI7OZvH1DDJTSFuVUtcQRmH
	 LoTFNZD/mV7DfN9b7Lc1DlRsgvwia42+kezY6iKdGxWHN2ENgFtQAQYMNdpY3ITvtwOso
	 mpZBsrdG6i/Tyt9NGxyNhQB7n6o2I8JZfWA7diRRAgwrN4AjyGHQ3RbbXWLle5Oz2KP2h
	 eqhuebPEGNlgDN7fuBUNO552GL2kVpfKimlHIt4rfCYkJWeJz6zZmxMtumIEaa9wnVQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9F46E1F0092B;
	Wed,  9 Dec 2026 18:39:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796841588;
	bh=WlU9nHQsHdebdZAfXYXUcuplXA02yvdJD8efS/uMTaQ=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=J0/gnfK4Ztj3XvCxVjSki0HYMWue4ssweJ4QdTRjmIqkzgdy9TZI01wG7iE9hPjHm
	 sY9pvOxj/6W5d5QNTeL2V2DAFe4mu+S/AeR1GCeg9l6j+ixuhspUL/Hu3sfc/6z806
	 BezeUM05ac1ZwLhQHvWEGiVNWWFn4OtiZQKMJU4iKnmF9sbSOG4uYJ2gaaRWPB+R1X
	 fSgppTD0mNC0zFuSB+fo+zXU8aH5QjFJCKgDreCUNxUg6T4FBNpRwN96NY4LasQV5R
	 ampAqejvjTzTbL9LlcucX1zFt+/HIrzMvMDZmS2SlhfYZvCQ7OGCzcWLNUJWjBoo2P
	 eaauzlHNDvoSQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 33A9E51AFA;
	Wed,  9 Dec 2026 18:39:47 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Subject: [PATCH v6 0/2] btrfs: do not split COW direct writes at old extent
 boundaries
Date: Wed, 09 Dec 2026 19:39:45 +0100
Message-Id: <20261209-btrfs-cow-dio-extent-split-v6-0-8204ecc8509a@proton.me>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/43OTW7DIBCG4atErDsVxhibrnqPqguGn4aqBQuom
 yry3QvJxvLCyvIbjR69V5Jt8jaTl9OVJLv47GOoQzydiD6r8GHBm7oJo0x0jHLAklwGHX/B+Aj
 2UmwokOcvX0AJR43CjqIxpAJzss5fbvjb+33nH/y0ujSxfaDKFjCpoM/tdLddTBAq3B7OPpeY/
 m55S9egh0qWDjoYDcXRMmSoxeucYonh+duSVrKwLTUcUqxStNe8w14qN+Ce6reUOKR6oKBRWs5
 HOUkt9xTfUtMhxWvVZBTDYXLjZMyeGh6nhkppSZXgkrGRsi21rus/7y1Z6yMCAAA=
X-Change-ID: 20261204-btrfs-cow-dio-extent-split-a6f0dab10bdd
To: linux-btrfs@vger.kernel.org
Cc: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>, 
 Qu Wenruo <wqu@suse.com>, Filipe Manana <fdmanana@suse.com>, 
 stable@vger.kernel.org, Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=4039;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=zgvlpy2K6XyhqczXDbv9QlFKudLLRYrVfVq925vcXOM=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmzJBUXHj6jOqkvfqz+57Kpc2fROft2gQzqdYsfPrpDf/
 Pz2Ih2ujlIWBjEuBlkxRZaO/zdCfEK+fVoWp9UHM4eVCWQIAxenAEzktxwjw4duvhDpuezab1Y+
 mnN22jvN0gjWZ8envEx/IMg8Z4Z70XpGhpkl69xjrsl6NmgH5N44uTpFo2LelWIpjY177llMzb3
 ziQEA
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me

Patch 1 lets a COW direct write map past the end of the extent it starts
in, so that rewriting a fragmented file allocates large extents again.
Patch 2 lets such a write start on a compressed extent instead
of falling back to buffered IO, as I offered in the v5 thread.

Test btrfs/366, in the fstests series sent after v1, covers patch 1.
At 16 KiB and 64 KiB node sizes the test fails without the patch and
passes with it.

---
Changes in v6:
- When a mapping goes past its first extent map, look for preallocated
  extents only when the inode has BTRFS_INODE_PREALLOC,
  as should_nocow() does for buffered writes. Other inodes no longer
  fill the extent map tree with maps that the new extent drops right
  away.
- On an inode with the flag, one write looks at each extent map once.
  A later mapping of the same write resumes the scan where the previous
  one stopped. A single 128 MiB direct write into free space in 4 KiB
  holes (v5 measured 1 MiB writes) took 17.2 s with v5 (329 million
  btrfs_get_extent() calls). It now takes 0.36 s with the flag (45184
  calls) and 0.34 s without it, against 0.67 s without the patch.
- New patch 2: a COW direct write that starts on a compressed extent
  no longer falls back to buffered IO.
- Link to v5: https://patch.msgid.link/20261208-btrfs-cow-dio-extent-split-v5-1-c90a64922702@proton.me

Changes in v5:
- Stop capping later mappings at the length of a short allocation, and
  drop the zoned special case with it (Qu). With free space in 4 KiB
  holes, a 128 MiB rewrite now looks up extent maps 137422 times instead
  of 34553 and takes 0.21 to 0.25 s instead of 0.18 to 0.19 s (3 runs
  each).
- Compressed extents no longer end a COW mapping, since the write
  replaces whole blocks and never reads them (Qu). Only a preallocated
  extent ends it now. The inline extent check is gone too, since
  the tree checker only allows an inline extent at offset 0.
- Keep only the first paragraph of the function comment, and add a short
  comment at the preallocated check (Qu).
- Rebased onto for-next 37494188799.
- Link to v4: https://patch.msgid.link/20261208-btrfs-cow-dio-extent-split-v4-1-8da2b58f78dd@proton.me

Changes in v4:
- Sent on its own, without the nbytes fixes of v3.
- On a zoned filesystem, do not cap the later mappings of a write after
  a short allocation, since the allocation may only have filled the rest
  of the active zone.
- Commit message: re-measured file extent item counts. The v3 counts
  also included key pointers in internal nodes.
- Rebased onto for-next c1cd84c09d57.
- Link to v3: https://patch.msgid.link/20261206-btrfs-cow-dio-extent-split-v3-3-cb9e447989c9@proton.me

Changes in v3:
- Cap a COW mapping at fs_info->max_extent_size.
- After a short allocation, cap the later mappings of the same write
  at that length (in a 128 MiB rewrite into 4 KiB free space holes,
  35318 extent map lookups against 294169 in v2 and 32768 unpatched).
- cond_resched() in the extent map walk.
- Extent counts instead of throughput in the commit message.
- Link to v2: https://patch.msgid.link/20261205-btrfs-cow-dio-extent-split-v2-1-03c41b39af5b@proton.me

Changes in v2:
- Fixes: points to f85781fb505e instead of e9b7b9d9e78e (Qu).
- Shorter commit message; no code change.
- Cc: stable stays at 7.3+ (the patch uses extent map helpers renamed
  in 6.16).
- Rebased onto for-next 14c2fa7e3d.
- Link to v1: https://patch.msgid.link/20261204-btrfs-cow-dio-extent-split-v1-1-7d0b7e2b2bc6@proton.me

---
Ernest Borowski (2):
      btrfs: do not split COW direct writes at old extent boundaries
      btrfs: let COW direct writes start on a compressed extent

 fs/btrfs/direct-io.c | 88 ++++++++++++++++++++++++++++++++++++++++++++++++++--
 1 file changed, 85 insertions(+), 3 deletions(-)
---
base-commit: 37494188799bfe4da990920396a7e2f9cefcf0d9
change-id: 20261204-btrfs-cow-dio-extent-split-a6f0dab10bdd

Best regards,
--  
Ernest Borowski <ernest.borowski.git@proton.me>


