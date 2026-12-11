Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998976;
	b=u6b7wt9fCTBbRMhEWhuigdod02cYZJyQ2IUZhSQJ89IYxytn1kvCkxS5ldvZkRSRUWqm
	 UKJaVCTjhoN56FJ2wFU297oYiA6dJTM40nxyTXm5LmF0xUoxgyX+LyseYeegDSuJSxU6N
	 4qKU6LT3xbUR2IOgeEr6FT5SVUmyb83ATQMMDpvqb0ki4hOgY5SISWJPPmki6KcdQwd5g
	 KutM+ZytKQWUHlXQ2OZ4hC5gxClbRP3RdI4TGiYtIS61c7bdY5+RA9H/iHpSMCbyLItzM
	 inIdiR/UmaHpXTR700Nvam5HVvmSa3Cqg5Jt27OL6NhtcGDLoscYF/lwiNFlHme+KSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998976;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Tui6nmnatGFKct+5R4xzDor1HqtXOxFv6WPFqwazxik=;
	b=E6wYwCf7pr8x6JNPAz9+N19Nu94gpy4cctxmnUAOXtNKPsPdjmr5++9T5hW0KB5LFgch
	 asbioeivCUkn9JUvFgrZXwKodHzZVx4GUb7q9eM+0eWnIW1+RaqPoLDCRNFTPZQiFGt6K
	 9LpUjeGMoaudpUxDe1oYYq0Ex7iJaLc1qjiKkw88iVsKTbr0dIgeaSVS8SAFripDemd5A
	 twqq1MwW1wbvvwovv7S068HHna3of07+mdR6ADuLQkwk2i/wOxa4CydHS0sHgNtaHKIoL
	 RZG7tWJqRX1U+gnM7GSpZaD7s3F1+vFmiLGjOxG/woSGfEQ7ns0lQw3YUBCKF/lQtSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gSk0FNx2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4649606A31A;
	Fri, 11 Dec 2026 14:22:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gSk0FNx2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C402B1F00A04;
	Fri, 11 Dec 2026 14:22:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796998976;
	bh=Tui6nmnatGFKct+5R4xzDor1HqtXOxFv6WPFqwazxik=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=gSk0FNx2NWC0BFfP30OOOYTr1tCBsgtA+nVbxJ9RauqY4f2YMaXSdmu9wmpx6+tFQ
	 Nq+1r18+OqaONCJA6y/9YEInPiG5SstPy3fGi1hoAwAlwl7c/COydsRj4uahyyUYaH
	 InV+NKiB1GRiIhb7tWqqZ+joLqiSVx57GK0GteZ/TR7aGjPtu47I3t7ym7+e8Xi7cO
	 0UpHYHxPRxV8+5bC00GmlXwVdNTSBahkS6LniF1+9ZcPlnfuI7KsbX03WJHyIUsUFZ
	 0LodmZcYJnqh4QRcG/lfe7nffWpRU9VfCMeZYxkWBdgI1FOQF08dfmMazVWgN0Gm8v
	 M56KsL6Da/3zg==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 11 Dec 2026 15:22:18 +0100
Subject: [PATCH 2/5] fuse: drop the mountpoint check from
 FUSE_NOTIFY_DELETE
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
Message-Id: <20261211-work-mount-trap-invalidate-v1-2-09daaefa03f1@kernel.org>
References: <20261211-work-mount-trap-invalidate-v1-0-09daaefa03f1@kernel.org>
In-Reply-To: <20261211-work-mount-trap-invalidate-v1-0-09daaefa03f1@kernel.org>
To: linux-fsdevel@vger.kernel.org
Cc: linux-btrfs@vger.kernel.org, fuse-devel@lists.linux.dev, 
 Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=1361; i=brauner@kernel.org;
 h=from:subject:message-id; bh=Slz4FCIXwC9oZKugMYAxyvtIO/kFficId1KWsuAK0EE=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrHAcxCP///ITRPAJUQLWEvinVJ4l+PGzOQ6V4S
 uiaf50pHQiJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxwHMQAKCRCOsFbVPuyx
 Lb4SD/9IZioHtncAdQpTDRcEphxglI79eX+YknDD1cj6deF4bjsqslaHf/tstxMWIgk+dwqIRTD
 B7T7Six992vtpNaPKlgxUDBf4rRdNElHSR15bG8YFs1btmtTCcsoLnZsqYAIrD8q6Bx2IH2otfI
 o3cgTVhF0Qmivav9DAuTOEbNyD/8yTiv+AWkkkdlhWPrHnPmY+dewg38sAYK4fiPn5BPacL/Vxz
 1Ju6+La7u2LDeicVm3oHDBIDBYCvHvlAu79708bW9qoMKyHHN31GrIOddTmOqgIhxqmPpGWF+w/
 1+z7l/JAJm8HpyhMREsNVw+EVEpKBtZCclsMMgzNEiRJN5u1jLUah/ZsbDaUrUsb1UjQuwjSKm9
 XLW6AbtuwLnFIAyXf2q1nuadhTnJbt90IqaVDmskBHLEAVk4l4KMmbQ06Bb3YsyjKFk7FGZ2vUq
 FuxhHXJ5I+F8FELEFNzkI/LyHj5Vq8T5ExBl3y8jiQbjFUkt8ZLxcivDJnlyBWNwedBOmNs208Q
 9it19tuG1ib0aslORhD+Igsa8m/xyzvXZvXfP2zTGkv+wVNva4+mF/RT+mnn3TNLcAqO4oXUy8U
 UaSgJmKLnRDN6fNBlg6pH0jCaZjMg0q9LQ9ArXKbyUwvI/lAg/GU2r2EyiJyrJLYcDtb/JsBrlP
 83NJ/msoUARZ9Kg==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

fuse_reverse_inval_entry() calls d_invalidate() on the entry before it
checks anything else. Since commit bafc9b754f75 ("vfs: More precise
tests in d_invalidate") d_invalidate() gets rid of everything mounted on
and below the entry so the d_mountpoint() check that follows can't
trigger.

The next patch keeps a mount that is mounted on the root of a bind-mount
of the entry when d_invalidate() removes the name, just as unlink() and
rmdir() already do. The check would then fail FUSE_NOTIFY_DELETE with
-EBUSY for an entry that has nothing mounted on it by name. So drop it.
Miklos wanted that whole block gone anyway (cf. [1]).

[1]: https://lore.kernel.org/CAJfpegs+o01jgY76WsGnk9j41LS5V0JQSk--d6xsJJp4VjTh8Q@mail.gmail.com

Cc: stable@vger.kernel.org # v7.3+
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/fuse/dir.c | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/fs/fuse/dir.c b/fs/fuse/dir.c
index da23ccd8685c..a2dfbff40922 100644
--- a/fs/fuse/dir.c
+++ b/fs/fuse/dir.c
@@ -1636,10 +1636,6 @@ int fuse_reverse_inval_entry(struct fuse_conn *fc, u64 parent_nodeid,
 			err = -ENOENT;
 			goto badentry;
 		}
-		if (d_mountpoint(entry)) {
-			err = -EBUSY;
-			goto badentry;
-		}
 		if (d_is_dir(entry)) {
 			shrink_dcache_parent(entry);
 			if (!simple_empty(entry)) {

-- 
2.53.0

