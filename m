Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796171693;
	b=ZK0peO5xkkFZ28ZR454XLAvKIiJUBiebXJn2oguR9SzYsxSaLE0Vp2M6swwxD0zEwSFC
	 ubOMcEAc/4c+/i27cVHHqjMLkP+DJLFuuRTEiJy25y/qEeJ7MuKWNisQn6JdkDn+LXeEA
	 9J7rML8hwYY73AatUo882eLOoh3UflxFcJ1k5E8tAHceVVOPsWG7K+lYZjbCW84g/C9oW
	 GofTPqYT0pOZcp1NSPUM0jY5/sDBH4Ra94Gk8T8bSBMxF/8O4B7fVMQtZWBnl8EZ26ONp
	 7Xilso1L427k0daK17Y0BWgdsW3XCirSAy1JlG/zSSir2bl7ZCMLFTJLlRRHz2USszg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796171693;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=uy6yDhw6K/5oJzeLaMdIo2YXCwbXbECgtwJpgXyIOn0=;
	b=EcmWIu5/feodVW2DL2uLOXVh8ZtZtEEberzdUsQlUkqM+Y4DUwLhddeOmqaOAxDmCsaH
	 HyvVqaLd5ZMfjC1KmsiVM7aOGP0KEA+sqKjDwlQPiO8StNPpBkMo2+ilEN1kQWKqctfHh
	 rTi5hpZAqVuNcB53uSfQQc9gym41F6FYFLoYyl88QSHAAP5xAe52TurYEox3N9zmFd+K8
	 sCEzznkiot2/d3vqu10E37pb+jz7ib1OPTKI3We7sNxtvuf6JIOXxmsym+rJg2KA3wsSn
	 oNJjAiMUKvXrlG8eMwHv1nNpi38lpraqYqmMdKvVd92ScbOl2x+tncOz3OBh+5G5eKQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dh1rE0gz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D328606A327
	for <linux-btrfs@vger.kernel.org>; Wed,  2 Dec 2026 00:34:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dh1rE0gz
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796171693;
	b=vZD7jYsDpSWhheIUI3s/UfmMDEU6fKIwrE10sA+uGqfG8AG2eH/snlyWvTsGnCgeUsDi
	 MXZnNU5acDloDeqeYXwr/iN+JloNGFDsWdshXdnhclk+qPs8gNJvj67D+0Vi/ZyMWrcls
	 kWbVdZXK2d3AR3L7rrLTu7crAU6KQEd/UYCwrZWkPH7fol33636Goru+t/IJWimsdZzZG
	 3pIMq/GLaM69JVSTUlWceqbuhfPqPSqs7iBGVpnZPgmmVw8UnTVk9o0rK6JPOV/T+FgTm
	 X8BoRyg5aZo3ISUHL81R/tTKASOuPGdwcMBlXeWBIM3nmxR1T3pJP7qfN2FY0US3Ryg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796171693;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=uy6yDhw6K/5oJzeLaMdIo2YXCwbXbECgtwJpgXyIOn0=;
	b=CmQCfp7XiXMNwy1eUiBAt3bYSfxNdyjNHKYceKOyCFi3S56AfXI5p/pvaO0KesdCtVBH
	 994rJs7WqcdoTZOEe0MoL1m43RGQCJaMrmjQ8m3oQU+MaBuNwDR/R6CgxpBR0TZJ6SlTu
	 98HStTcK14xcbJ7lZh0MmSfaW8mfyz1zfiy4VYuOIj03wOYe5bJoTakGioTjYcNwZLEyY
	 ek1OIsKsHvYRNKDeFKCgjGpxQASFDLApYEv4TRa6bkv7SRXXMtdpreIJgsa8FPyJ7k1zf
	 x3gtcbaB+6BsRYRlaW3/2wzoHyXWDvntILBn4M4BgIsgHdScrCFKJVsjcf8G/i47Miw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 794BD1F00899;
	Wed,  2 Dec 2026 00:34:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796171693;
	bh=uy6yDhw6K/5oJzeLaMdIo2YXCwbXbECgtwJpgXyIOn0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Dh1rE0gzNxH0RkkQ592Fqh1rR+6TM6gtW9F1B+F4ie0Ktknf+JjW3FCYpWJ+9DruH
	 6lfLWPfpSXCFVzZmVt/L8bRS6FQ+l3W00v5WGa/YmfvP2TldpygXZkxF/Y4dQ2DSFU
	 K7MY/g3XyeF7Wtdx3gn4aoiaL0kILbP3lIfBBHIvrmWBiexQWbakwaHXCacfBn/pXr
	 MBfM6vpec8hscx84hl83bLc2LoloIIoMPnET8JBAO6tNN4Y4vfUz4eyP68PVowBNuN
	 /Uy8FRLqvFAdM1zVimdJ2xlpOpn5aho1zrYFtLupRnwWKycu9og8I6Xu0mD/iXWYRu
	 GquYq7/IfaaEA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 037E44F193;
	Wed,  2 Dec 2026 00:34:52 +0000 (UTC)
From: Karthick Kumaran via B4 Relay <devnull+karthickkumaran.asv.gmail.com@kernel.org>
Date: Tue, 01 Dec 2026 16:34:44 -0800
Subject: [PATCH 2/2] btrfs: serialize the remaining runtime updates of
 inode->flags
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
Message-Id: <20261201-btrfs-inode-flags-race-v1-2-94aebc02daa1@gmail.com>
References: <20261201-btrfs-inode-flags-race-v1-0-94aebc02daa1@gmail.com>
In-Reply-To: <20261201-btrfs-inode-flags-race-v1-0-94aebc02daa1@gmail.com>
To: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>, 
 Nick Terrell <terrelln@fb.com>, Anand Jain <anand.jain@oracle.com>, 
 Boris Burkov <boris@bur.io>, Leo Martins <loemra.dev@gmail.com>
Cc: linux-btrfs@vger.kernel.org, 
 Karthick Kumaran <karthickkumaran.asv@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796171691; l=3019;
 i=karthickkumaran.asv@gmail.com; s=20261201; h=from:subject:message-id;
 bh=lRJbVVTmfuBo6z9+rTHcwVa6dA1rjoWX73gNctfPZUk=;
 b=DZ0kTzliu6AwbMmWwY+mRC7M2KStCEHres/dt92M3ItnfHR8w8yctc7hZxXzpeLxuLdFI8y6l
 oU7sxeeiwD/C+4f4mbLhgve8LoPBdqXmUvAeV5uEMKjNvUBhRxtJ/gT
X-Developer-Key: i=karthickkumaran.asv@gmail.com; a=ed25519;
 pk=HwK16Nrj8POCgNqn86RsHS7oXoo+y5CTJNTtHf95UBQ=
X-Endpoint-Received: by B4 Relay for karthickkumaran.asv@gmail.com/20261201
 with auth_id=1715
X-Original-From: Karthick Kumaran <karthickkumaran.asv@gmail.com>
Reply-To: karthickkumaran.asv@gmail.com
Content-Transfer-Encoding: 7bit

From: Karthick Kumaran <karthickkumaran.asv@gmail.com>

Besides btrfs_fileattr_set(), two more places do plain read-modify-write
updates of inode->flags on a live inode, and both can race with
compress_file_range() setting BTRFS_INODE_NOCOMPRESS from a writeback
worker:

- prop_compression_apply(), reached via setxattr("btrfs.compression")
  and btrfs_set_prop(), toggles BTRFS_INODE_COMPRESS/NOCOMPRESS;
- btrfs_prealloc_file_range() sets BTRFS_INODE_PREALLOC from
  fallocate, while earlier dirty pages of the same file may be under
  compressed writeback.

Either side can overwrite the other's bit.  Convert both to
btrfs_inode_change_flags() so that all runtime updates of inode->flags
are serialized by inode->lock.

Updates done while the inode is being created or loaded
(btrfs_inherit_iflags(), btrfs_create_new_inode(),
btrfs_read_locked_inode()) happen before the inode is visible and are
left as plain stores.

Signed-off-by: Karthick Kumaran <karthickkumaran.asv@gmail.com>
---
 fs/btrfs/inode.c |  2 +-
 fs/btrfs/props.c | 12 ++++++------
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/fs/btrfs/inode.c b/fs/btrfs/inode.c
index 7ea5e4063cb7..5226fa250059 100644
--- a/fs/btrfs/inode.c
+++ b/fs/btrfs/inode.c
@@ -9271,7 +9271,7 @@ int btrfs_prealloc_file_range(struct inode *inode, int mode,
 		inode_inc_iversion(inode);
 		if (update_times)
 			inode_set_ctime_current(inode);
-		BTRFS_I(inode)->flags |= BTRFS_INODE_PREALLOC;
+		btrfs_inode_change_flags(BTRFS_I(inode), BTRFS_INODE_PREALLOC, 0);
 		if (!(mode & FALLOC_FL_KEEP_SIZE) &&
 		    (actual_len > inode->i_size) &&
 		    (cur_offset > inode->i_size)) {
diff --git a/fs/btrfs/props.c b/fs/btrfs/props.c
index 271f169aa5b0..481272188454 100644
--- a/fs/btrfs/props.c
+++ b/fs/btrfs/props.c
@@ -334,8 +334,8 @@ static int prop_compression_apply(struct btrfs_inode *inode, const char *value,
 
 	/* Reset to defaults */
 	if (len == 0) {
-		inode->flags &= ~BTRFS_INODE_COMPRESS;
-		inode->flags &= ~BTRFS_INODE_NOCOMPRESS;
+		btrfs_inode_change_flags(inode, 0, BTRFS_INODE_COMPRESS |
+						 BTRFS_INODE_NOCOMPRESS);
 		inode->prop_compress = BTRFS_COMPRESS_NONE;
 		return 0;
 	}
@@ -343,8 +343,8 @@ static int prop_compression_apply(struct btrfs_inode *inode, const char *value,
 	/* Set NOCOMPRESS flag */
 	if ((len == 2 && strncmp("no", value, 2) == 0) ||
 	    (len == 4 && strncmp("none", value, 4) == 0)) {
-		inode->flags |= BTRFS_INODE_NOCOMPRESS;
-		inode->flags &= ~BTRFS_INODE_COMPRESS;
+		btrfs_inode_change_flags(inode, BTRFS_INODE_NOCOMPRESS,
+					 BTRFS_INODE_COMPRESS);
 		inode->prop_compress = BTRFS_COMPRESS_NONE;
 
 		return 0;
@@ -362,8 +362,8 @@ static int prop_compression_apply(struct btrfs_inode *inode, const char *value,
 		return -EINVAL;
 	}
 
-	inode->flags &= ~BTRFS_INODE_NOCOMPRESS;
-	inode->flags |= BTRFS_INODE_COMPRESS;
+	btrfs_inode_change_flags(inode, BTRFS_INODE_COMPRESS,
+				 BTRFS_INODE_NOCOMPRESS);
 	inode->prop_compress = type;
 
 	return 0;

-- 
2.53.0


