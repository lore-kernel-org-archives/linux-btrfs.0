Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796171692;
	b=aJHK2Jc8D5d3MaHFTdbxMhuKG1mJQLta6rSiZOQ24gXAWU7ql2CxSZb+hEawNMZk6Dro
	 5ahVcg2CyOQka7bTgE3eTG0dNnIMHxGZfEreo8qbzILHuxNBXO0NAAq7kXHPfGiOp/7zk
	 dbwsQW3frlRNtNFPoOQXz0h07QNesdvs6i/fmqozlf687OcZOPPif7nY4jG/QxPy5rRGs
	 EqCSWT77aoAiQs4wvnysQ7SNtnFxp+FuYGlLvX0XKrCdMYKR48QAU0fuQCHuDUkpyR0/m
	 L8HTXWHo56//aPv79PHnnxLoiIdz1Bni6OsrxOGEvv6TLg7lUWzySLHfOJcjMmCM00w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796171692;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=8TFsupXgCJmq1SGg4bNO/aDtryVmnG9eb6hYKFzpsC8=;
	b=S4mRXq0yCIsULgUrK1Q7a1aZQKP6AwqmbHkXlkRCZ/qGQdEHsbVqhb8ThoYJEuufNiwo
	 UvQbUWk4Yf+YKe+Hp1ycInKn5kTjkoKaKKnJN/v2w0ZBtc9axfP5sxu3qrDd4uPyRV4ZB
	 90g4LG4eMwmHHhxgJdqCGUMsks9iS+EbqTi5S0pUpMLHoJc8iX1NHg5N7Q3LpjQDYVrCJ
	 2UeFSqs0E0alaJhSNs4rs7gB1JltHLGVicSrQUk5eS5cgHIRfwXJMzn9QYl/4gW0wvgx+
	 117y2WWE+EKRoiGgFS34nyp4XJc49sWETM3AXYZTsuCGud7SPpTVA3XKGjcrsj3sNug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FonKxvMJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4A1A606A31A
	for <linux-btrfs@vger.kernel.org>; Wed,  2 Dec 2026 00:34:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FonKxvMJ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796171692;
	b=vvi1F4EnMHv0O9ryeCyzlgwgbxlAE+F9mCkDlL9eBDzxE5JnRSggI77qL5E/dbZ2Ck1H
	 BmiYK36jgCh+Fn7RP0fgX1SOQtyKgt++VGH9YylA9p/zPtH4TMnKLKlwQtRgeJ6I1EaUN
	 xBTaFeqHAA9gmQPlrUqXLCTexEmcsjQBKu7YBp729/NeuETfbzoizexVbsuPoZ+VO4wf6
	 DxS3polWyVPQxl3L9umq8wSIi4HNG6AylsZ0FlLnlz9EfrPC4PQFdQNVKyOE0SA2z9jTN
	 x7ACC6FlY0rhAxTA1APNdSSZrRXSvGFrL8MBkJ57w8lM7P1foXF7+fJe3jACpgvnO5w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796171692;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=8TFsupXgCJmq1SGg4bNO/aDtryVmnG9eb6hYKFzpsC8=;
	b=Hmb5sa3gtFpAwdvnkTD2RQz3aaIgP1T+wEHuCFyabua2bETWpKzfB3+E2HCq/Te6DFLO
	 5K5yi98hi0B89adG6nktu6K2XHAtp5XbuwKkyYuWycor/oVkZStC6DGJLrqfpoY1eM02I
	 dgNcQ0K/Dl+ZiOBWSkOAy59c5Rxn1SCGtX+743CuT3fyNCLefXDcZ/20kwnxeq7ggdMNT
	 zTdyNkAlfSRGHVxDyLXfYs19b3cOWuy9N4IxbqqCT81W6m+HNdCyw7cXkSkA6L73ObjDJ
	 Om+HJNgsLjAloCJfJlEZUF+BleCEhCt9FstCVYvMC2hdWHz3v/NsFOD7AMOfn6/35qQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B98CF1F000C1;
	Wed,  2 Dec 2026 00:34:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796171692;
	bh=8TFsupXgCJmq1SGg4bNO/aDtryVmnG9eb6hYKFzpsC8=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=FonKxvMJ2b0eenJ8X0oBDEOwK+Bxc6viitIWCku2qy8VgxlOjbgW66HpvpyqA1vZP
	 BTFn0Cv9gAHWiGmGn7Yzq58eJ8K10bpTlATcGOVAAvD8pI+TkK/qzGlHZDz78gK818
	 tnSKuaz6UxQnLXqO+Vrjved3Hfr9yBsRD6AXG1sugxDRDzGrBa+24bGoldDCcoUzo9
	 Oc/jKjo0xD5FcWz4xUp30svlHSrCcuicBmJzdldLMP1Eud+21UtdAa1kNyxx7AQJEf
	 TYwqX7UJznJjmRGFkt6SozU8Hu6N4iap10zHDsrho1tN4pmj5V26tgczLaIkMA4NnB
	 i9l3ysNfo5jbA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 489664BA90;
	Wed,  2 Dec 2026 00:34:51 +0000 (UTC)
From: Karthick Kumaran via B4 Relay <devnull+karthickkumaran.asv.gmail.com@kernel.org>
Subject: [PATCH 0/2] btrfs: fix lost inode->flags updates against
 compressed writeback
Date: Tue, 01 Dec 2026 16:34:42 -0800
Message-Id: <20261201-btrfs-inode-flags-race-v1-0-94aebc02daa1@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXM0QqDIBjF8VeJ73qClibtVUYXn3pswqpN2xhE7
 z5Zl78D579TQU4odG12yvikktalQl0a8ndeJogUqqmVba9aqYTbciwiLWuAiA+eisjsIbTs2cX
 IttOO6vmZEdP3H76NpzNe79rfzpEcFwi/znParo2GBrcGYTC6ByN0XurAGKyDsdbIjqNiR+Nx/
 ADcKYgLswAAAA==
X-Change-ID: 20261201-btrfs-inode-flags-race-406abffa734b
To: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>, 
 Nick Terrell <terrelln@fb.com>, Anand Jain <anand.jain@oracle.com>, 
 Boris Burkov <boris@bur.io>, Leo Martins <loemra.dev@gmail.com>
Cc: linux-btrfs@vger.kernel.org, 
 Karthick Kumaran <karthickkumaran.asv@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796171691; l=2179;
 i=karthickkumaran.asv@gmail.com; s=20261201; h=from:subject:message-id;
 bh=tYuNJiIaFk7sYFHjjwx0D51JFo9id10TbEyaCmkWCq0=;
 b=tHgborBsn/bnZoxPnCvpVAqJ2PZbp+FNZQd2Ob6hLlIZUqYWLW6wxkCVUQxujR8h54Wn67yIa
 RU9m2FwOOCRDiEYKypASHsT2rYz/b7hcJ7KhwEGr9pV46+9xJYtRau7
X-Developer-Key: i=karthickkumaran.asv@gmail.com; a=ed25519;
 pk=HwK16Nrj8POCgNqn86RsHS7oXoo+y5CTJNTtHf95UBQ=
X-Endpoint-Received: by B4 Relay for karthickkumaran.asv@gmail.com/20261201
 with auth_id=1715
X-Original-From: Karthick Kumaran <karthickkumaran.asv@gmail.com>
Reply-To: karthickkumaran.asv@gmail.com

compress_file_range() sets BTRFS_INODE_NOCOMPRESS from a writeback worker
with a plain read-modify-write of inode->flags, while btrfs_fileattr_set()
samples inode->flags, starts a transaction, and then stores its whole local
copy back.  Either update can overwrite the other.

Patch 1 adds btrfs_inode_change_flags(), which does the read-modify-write under
inode->lock, uses it in compress_file_range(), and makes btrfs_fileattr_set()
apply only the bits it changed.  Patch 2 converts the two remaining runtime
writers (prop_compression_apply() and btrfs_prealloc_file_range()).

Reproducer: on a compress=zstd mount, toggle FS_XFLAG_NODUMP with
FS_IOC_FSSETXATTR while fsync()ing 256K of data that passes the compression
heuristic but does not compress.  On a 4 CPU arm64 VM (7.4-rc2 + KCSAN):

  unpatched: NOCOMPRESS lost in 630 of 3000 iterations (loop device)
             and in 422 of 2000 iterations (virtio disk)
  patched:   0 of 3000 and 0 of 2000

An fstests test based on the reproducer is posted separately to fstests@.

Karthick Kumaran (2):
  btrfs: fix lost inode flag updates between writeback and fileattr_set
  btrfs: serialize the remaining runtime updates of inode->flags

 fs/btrfs/btrfs_inode.h | 27 ++++++++++++++++++++++++++-
 fs/btrfs/inode.c       |  4 ++--
 fs/btrfs/ioctl.c       | 15 +++++++++++++--
 fs/btrfs/props.c       | 12 ++++++------
 4 files changed, 47 insertions(+), 11 deletions(-)

base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa

Signed-off-by: Karthick Kumaran <karthickkumaran.asv@gmail.com>
---
Karthick Kumaran (2):
      btrfs: fix lost inode flag updates between writeback and fileattr_set
      btrfs: serialize the remaining runtime updates of inode->flags

 fs/btrfs/btrfs_inode.h | 27 ++++++++++++++++++++++++++-
 fs/btrfs/inode.c       |  4 ++--
 fs/btrfs/ioctl.c       | 15 +++++++++++++--
 fs/btrfs/props.c       | 12 ++++++------
 4 files changed, 47 insertions(+), 11 deletions(-)
---
base-commit: 4e4ea25ed9546eaed3c04dae97be577503af1ab8
change-id: 20261201-btrfs-inode-flags-race-406abffa734b

Best regards,
-- 
Karthick Kumaran <karthickkumaran.asv@gmail.com>


