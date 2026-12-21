Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797836793;
	b=mwVycbkhDXyppGBj6A1f1QwoRd6zbHqE0o8Ho5t/OldN0ILfcXhTQAuTr2irMKRI989W
	 vcHhH3jjmxc8GcTZARGATMxQ6/7CybRD+e1lqQ/FuBPWRvMZtHADI0cIqY9OigdYNBlzb
	 YIHfzMCoWPqfwQoj2ziTdUS2OgrBObla5fnBGEuNKha+dWlzNxUnJ/sf7eXvA8i/QpJjD
	 c5+9bcEkoxH9iUA3GNW0IlbIGWrME97/A8sR2tb1DKtEo1VGUKKISrlKt0mevABAeEh4b
	 THktdRAMQJVo1g/6XoX3EZiLAQdANjNe8SMPpBOg9HT/xw/4HogtwJFJwGSXtwxZiCQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797836793;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=jAW1WOr+3CcZU4Uzgx2GSJRKfTde8XpFvSS7qGrhHIM=;
	b=XO6+udGmjvxQSKR/wv912jNFXtErp47PXErUAaJQq1dihhIhqymhHfyEGKNf/9cqAMGR
	 t2WC7m3pbTDJDa/jj/zFLjFxkJTZ7stveb8fok+QwoSHIUI41o3WXQP27Noy5lyD/sEmA
	 buh1wY6rxJ3FZjurjaWY09jCB1zLruwwXJryGTciOB+VKAUl2P4SJIY/f6snur1vdRh02
	 dGDwqG5TahOaYhTyVrfuqmT2ykjx7v1qL+0+Bk0vmS1rHfqEnZeP1oQc1qOBghdov/m8q
	 hYwJvsYbfmfKC/KibytmPPAxbQQiTe6uGsRluLqeotREUXlWQ6fK75c3dqKOmKJJDCQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oYfW4MXS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59571606A31A;
	Mon, 21 Dec 2026 07:06:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oYfW4MXS
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797836792;
	b=mm+0VrUDtTOwkaymzqrzqxEJq1yDpMg5xI5Od9eA1n+VSSxbqx/oGw59iDkN4DUySLlt
	 wa1xnXzSBqXQPCvKpDTsZgiec33TpcqfWOwvvhJYyte/eumjVnqw00YDbLZ7/hGtfu/I2
	 1/U32Dlb1xtibbOWdhrdTTlVUDW2jQ2zQd4B5UMJ56wJlrJgfRjiyoUo6wf5bpWOLYCKu
	 ++Dl2p4mS7tudrhMoOdJ1Yzx/fjj/O1aJcM88ueNBomg1UnWWfjXc5zCh0z2CHX7pw79E
	 NGVbxVPmpj1u8sJZAJJQW4AASuklKqtfB7tT45s41Quw+g+SpGmq5u5xm8ds0KTBlZQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797836792;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=jAW1WOr+3CcZU4Uzgx2GSJRKfTde8XpFvSS7qGrhHIM=;
	b=IdnbKGo6vjswP3lnZ5aCN21zojZu5tVBh0R3jj1HtZnzSyuLUD2FhIymNLn6kAlpt0Nc
	 fHYYCCxLlA4PrQfM/r30DeV4tE6UauP4hO1zSXTcvx42xXsqS2BuZInwNhk6xO/q1SF02
	 wNV4BarHApx0zLne0hU6SWbb4ruUGwxHeTKfSOzj7tTrmwM+BzpQu8VEmpk+hkOW57qXF
	 57NJCX8jDUED8M0CQ8L+CcbJktTFmXhyIBZLvCSVWEuh8Khwb0pcIgGIgG2RQAGfLzA3u
	 xgA2C/ZdJ+/v4uZHeClt93yTbJQgbh7c3cHXAP6qkxIc5EBQLrl1kZCr2oEhKiE/aWA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 48AF91F000D9;
	Mon, 21 Dec 2026 07:06:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797836792;
	bh=jAW1WOr+3CcZU4Uzgx2GSJRKfTde8XpFvSS7qGrhHIM=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=oYfW4MXSXCHPyhci9od9GjNhShw7903rlLcdsAVYrIUF9V9Aoq1XKH2baTQeIIWWK
	 Pld9dRNF8Kub4G8RTarvP9q8uvjmUlwz124jyJbGtK8NZZj5AVOFZv6oUM/RmaZESt
	 F3g/6/hOrK//7xbOwhPyueUZ50Db/uXkwzREDlrs2ULK+4jMpH3D6fFQfo1pmmlQvL
	 1G8GQXZ0t5imJNCUGV0WdlQKDvSh1GGEks4yT5i7Qf4b4aFgEItURduFg7al9uBWSz
	 Zwp72IMySHUiEw5p2EEZnVscLX3g6+7S7fZ6OLoEh1sxNn1yAeIOvCA3mnFVeRYhbB
	 IFffZ9QJD0SPQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CD58F55FA6;
	Mon, 21 Dec 2026 07:06:31 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Subject: [PATCH v6 0/3] btrfs: fix truncates that fail at the qgroup limit
Date: Mon, 21 Dec 2026 08:06:30 +0100
Message-Id: <20261221-btrfs-truncate-qgroup-v6-0-4b9d44211fbe@proton.me>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3XOwQ6CMAwG4FcxO1vDJgh48j2Mh20UmIkbdoNgC
 O/uJjHx4qXJ37Rf/oV5JIOenXcLI5yMN87GcNrvmO6l7RBMEzMTmThxkZWgArUeAo1Wy4Dw7Mi
 NA1RHzjGOvMk1i78DYWvmj3u9bdmP6o46JCxdKOkRFEmr+7Ta2NYRWJxDOuiND45en2ZTnqBvi
 epPiSmHDLBuai4VlkJVl4FccPbwQJZKTMWPwot/ShGVOhMSC6G0rMWvsq7rG0/s590zAQAA
X-Change-ID: 20261207-btrfs-truncate-qgroup-8311e8314d4c
To: linux-btrfs@vger.kernel.org
Cc: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>, 
 Qu Wenruo <wqu@suse.com>, Filipe Manana <fdmanana@suse.com>, 
 stable@vger.kernel.org, Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3568;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=pqpzgat0Who6myieVPgYELwaevWybFJF64GO6QbUFec=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyN89/ibWU+s4uFvvzjM9lmibCS2V7+WW075nks+fP6n
 /f/pqK2jlIWBjEuBlkxRZaO/zdCfEK+fVoWp9UHM4eVCWQIAxenAEzEawfD/4K5y2bw9GWfUf//
 7MDaebl3d/v2/ZM33tgj0LzFsFWSdQ7D//isjGeMftF89c07Fzyf4ZsomWNyUk9+c22LVHnFL5F
 6VgA=
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me

A shrinking truncate at the qgroup limit can fail with -EDQUOT after
the ordered extents it waited for have lowered disk_i_size. The file
extent items past the new size then stay, a later write past EOF
over-counts nbytes, and "btrfs check" reports "nbytes wrong". btrfs/232
failed 11 of 360 runs because of it.

Patch 3 lets the truncate transactions use the global reserve, as unlink
does. Two other steps of the truncate can then still fail with -EDQUOT.
Patch 1 keeps the old size and the data when btrfs_truncate_block()
fails on a compressed inline extent, instead of leaving the new size
with the old data past it. Patch 2 lets the inode update in btrfs_setattr()
use the global reserve too, so a finished truncate no longer returns
an error with the cleared setuid and setgid bits only in memory. It also
skips the ACL update after a truncate, because the ACL does not hold
the setuid and setgid bits.

Patch 3 was patch 2 of v3 of "btrfs: fix two nbytes over-counts,
do not split COW direct writes". btrfs/368 and btrfs/369 in the fstests
series test patches 3 and 1.

---
Changes in v6:
- Patch 1: rewritten. v5 restored the old size but left the zeroes
  of the new EOF folio in the page cache. The data past the new size
  read as zeroes, and the next write to the folio made that permanent.
  Drop the folio when the truncate fails, with writes through mmap
  locked out.
- Patch 1: do not touch the size when no extent was deleted, whatever
  the error, and never make it larger than it was. In v5 a deleted
  extent preallocated past EOF did that (a 4096-byte file became
  8192 bytes), and a file whose size was past the block of the inline
  extent lost the hole after it.
- Patches 2 and 3: no changes, apart from the context in patch 3.
- btrfs/369 in the fstests series now checks the data too.
- Rebased onto for-next fbedd949320.
- Link to v5: https://patch.msgid.link/20261215-btrfs-truncate-qgroup-v5-0-902ae52bca92@proton.me

Changes in v5:
- Patch 1: when the truncate fails, restore the old disk_i_size instead
  of the end of the inline extent. The extent can hold more bytes than
  the file after an earlier truncate, if the system crashed before
  the zeroed block was written. In v4 the next truncate that failed then
  made the file larger. With a 3000-byte file cut to 2000 bytes before
  such a crash, 5 of 49 truncates to 1000 bytes hit the limit and left
  a size of 3000 in v4, and 2000 in v5.
- Patch 2: also use the global reserve and skip the ACL update after
  a truncate to the same size. Such a truncate drops the blocks
  preallocated past EOF, and v4 still returned -EDQUOT after that
  for a setuid file with an access ACL.
- Patch 3: no changes.
- Rebased onto for-next 0ec72da5582f.
- Link to v4: https://patch.msgid.link/20261208-btrfs-truncate-qgroup-v4-0-e9d91abe72b8@proton.me

---
Ernest Borowski (3):
      btrfs: keep the size when truncating a compressed inline extent fails
      btrfs: do not fail setattr at the qgroup limit after a size change
      btrfs: do not enforce qgroup limits on truncate transactions

 fs/btrfs/free-space-cache.c |  2 +-
 fs/btrfs/inode-item.c       |  2 +-
 fs/btrfs/inode-item.h       |  5 ++-
 fs/btrfs/inode.c            | 96 +++++++++++++++++++++++++++++++++++++--------
 4 files changed, 85 insertions(+), 20 deletions(-)
---
base-commit: fbedd949320b4a18845522c7d594abe4f3c7e80f
change-id: 20261207-btrfs-truncate-qgroup-8311e8314d4c

Best regards,
--  
Ernest Borowski <ernest.borowski.git@proton.me>


