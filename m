Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316881;
	b=oyFp7s3mnJfQDI5TuGhOng7yO5XnqKCPk8lBtnUdBqu9Cz6clFCa/GcnJ2wfZ9vBBLO+
	 5YEHAsO0B5dCn1pcSB5/6sLn7Gp9ievgTXHB1D5uV6JOfyIc1WqLA5LQVSI1KLDs7qe3C
	 CnD++CICGxn3MihVug9Xr4z08qjwU7nvnV+uGZv8HAbGxPsVbRttYmhm49WgDm9XWXfrJ
	 WJbfWWAaeXSriTMREkX2tJmVrpuHVPW5YqxJD/wsk7qds7J1iG5i1pINtihA9xuMqmmTp
	 +dY5I8yypRxJ5DO9CZKwX5EpbGa/SKwG6/ABpGhQ9/PB9OdaMlfdlL4cykvmqXmWVvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316881;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hdESQEpGFGVJZ++ikosMxOVyvEjTHoDbZR91+kOXXtU=;
	b=vhtj7FygYZBchkOKN2y67bmtAc3HLDQifeqUdAljsHzqgS5V4GrwLm1A14hXnKklmCqg
	 B7Hs2jHSYBPeuY3RhgxHHQOqMdgPBGyOKykaG63E6hAifsA/qDY5bXjWh47/tbm12jcRn
	 OWAbWKGzIbOhQpuzgDBNtwnXcOPGT/rVEwFEt4J9LhFZa1MctKfsQnByAqhayKcwNvUN5
	 C81g7JKJNYQr+lILVb6kWYgx+Ox5sKUJp9+MnloatPAM/kD0PcwOYAwmS5ISWnlHWiBOj
	 69RDx2ERYUAbcE2d8syQy2gE1x3G7AncQ0Bn6nDUzzudcgWJGUAQuCDfPq29jczkbhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=umyyXCdb;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=c0MYFkxb;
	arc=none smtp.remote-ip=125.209.209.18
Received: from cvsmtppost103.wmail.worksmobile.com (cvsmtppost103.wmail.worksmobile.com [125.209.209.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 859C5606A32C
	for <linux-btrfs@vger.kernel.org>; Thu,  3 Dec 2026 16:54:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 859C5606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=umyyXCdb;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=c0MYFkxb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796316878;
	bh=Dc2GHgvXffLlhHMR+S3rXWrSkUz6bBAS2ItO79Ph/Yc=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=umyyXCdb+77sna7hC/kNEiW3/i5+2dejwZ0dCYlty/6CSfuUwRRVHyBXdiHg3tl2+
	 Ix7Db1G2lBCq3XmohqyiBr+A51km+xvjOx2alWfa/65gj5VazNNBq0Zn/wkIU3QIPV
	 q5dFlG58sbgLy9p8uNFIi2FYf3nxok09HdEve01jUcmdBts8XhP0TjZbac/xySK4R0
	 Mc6soH124WFfqMjBhAEgP0wsKi2AGs557DWw5rH5+YgyBUfEucE33iwNRLVt0YCmCC
	 BUlSR3fTzfD1IUmyxy70Gm67mka2T/K37iK2a2UFHqwSsRdpx541oOrsuwh94NsZxI
	 JrKIKZIxvWQdA==
Received: from kr1-hmac-real-8 ([10.174.201.129])
  by cvsmtppost103.wmail.worksmobile.com with ESMTP id NwJ8NuGsRr+eTOxtAP1Q4g
  for <linux-btrfs@vger.kernel.org>;
  Thu, 03 Dec 2026 16:54:38 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796316878; bh=Dc2GHgvXffLlhHMR+S3rXWrSkUz6bBAS2ItO79Ph/Yc=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=c0MYFkxbuX+W3TpupzqJR4EqwDkRLJPPoqwztYo4gAzo6wV3oPho3jvlD2ZexQMI2
	 qjfgWwTqZ81xFaXYkjOXH6IQa0AxmAiQL57f9iwIerYu7s7KWeZbiYWmo/IqdofraA
	 PPOdTZA8qhmPbzBKAL9uXBWT2OGIMAFpNze5fEWBlP+f75x+lK/FoXL9AhPxB3QAeR
	 aoGOd7AJ2bm1hJtHMyqYHMnAM8uEdzXTliYIhh0VmSmYiYZ9QxPUHUI42K3q4w8xqD
	 aiR9eeI4iT8feZpx9B5j5VNr0KDJEX73yoUTSQj/wwwUsJSjxMijobzplSvOaeeDj6
	 2ToB7rJ2eqGTQ==
X-Session-ID: 2dQoQp61Tu28+PIOhEqovQ
X-Works-Send-Opt: w/bXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjA3YKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: IdY/KoMlFqJZ+Hm/Fqtd+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp103.wmail.worksmobile.com with ESMTP id 2dQoQp61Tu28+PIOhEqovQ
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Thu, 03 Dec 2026 16:54:38 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: David Sterba <dsterba@suse.com>
Cc: Chris Mason <mason@kernel.org>,
	Josef Bacik <jbacik@fusionio.com>,
	linux-btrfs@vger.kernel.org
Subject: [PATCH] btrfs: release path after default subvolume lookup
Date: Fri,  4 Dec 2026 01:54:38 +0900
Message-ID: <179621325129.2602895.11924465461211600620@skku.edu>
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

may_destroy_subvol() uses one path for both the default-subvolume lookup
and the following root-reference lookup. btrfs_lookup_dir_item() leaves
the path populated when the directory item does not exist, but the path
is currently released only when the item is found.

As a result, deleting a subvolume from a filesystem without a default
subvolume item makes the root-reference lookup lock an extent buffer that
is already held in the same path, triggering the recursive-lock warning.

Release the path after the lookup regardless of whether the item exists.

Fixes: 175a2b871f46 ("Btrfs: don't allow a subvol to be deleted if it is the default subovl")
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
The issue was found by an LLM-guided test generator that we are
developing as a research prototype.

A crafted filesystem without a default-subvolume directory item leaves
the first lookup path populated. Deleting a subvolume then reuses that
path for the root-reference lookup and attempts to lock the same tree
block twice. Mounting and modifying the image requires root in the
initial namespace.

The decoded trace is:

  WARNING: fs/btrfs/ctree.c:2019 at btrfs_search_slot
  btrfs_search_slot (fs/btrfs/ctree.c:2019)
  may_destroy_subvol (fs/btrfs/inode.c:4655)
  btrfs_delete_subvolume (fs/btrfs/inode.c:4744)
  btrfs_ioctl_snap_destroy (fs/btrfs/ioctl.c:2452)
  btrfs_ioctl (fs/btrfs/ioctl.c:5582)

The reproducer and patch were tested on v7.4-rc5. The patch was also
rebased onto Btrfs commit 14bf1d1d3641 and built there.

 fs/btrfs/inode.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/btrfs/inode.c b/fs/btrfs/inode.c
index 40dd87276cc9..cf9cc2a70160 100644
--- a/fs/btrfs/inode.c
+++ b/fs/btrfs/inode.c
@@ -4644,8 +4644,8 @@ static noinline int may_destroy_subvol(struct btrfs_root *root)
 				  key.objectid);
 			return ret;
 		}
-		btrfs_release_path(path);
 	}
+	btrfs_release_path(path);
 
 	key.objectid = btrfs_root_id(root);
 	key.type = BTRFS_ROOT_REF_KEY;
