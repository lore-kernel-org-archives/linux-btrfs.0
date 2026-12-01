Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796087709;
	b=bEwcLzUgCXIx8GReimqgVOhpzTPfYondLPsDJDQwcOisQ9P4rk9PpXmO4/j0fc0nhaGZ
	 69sDd9JSDR+TZzbVhGhccRGBR5R3nTAb3Zx9rRikcRdTrIZGHwfapFkdkNekIhr/Mkjeg
	 +NGx+pu1lOnI5koC9NeVFRDraEMwYtM4/udwBtGSH/uDB1To2iRxB5XTR2aYvL/Gqms1J
	 sHIV00EBC0wGUXBFifm4aC723use1k+DyllnwXj8aIoXt7wfEdnIuXzw7FRJ1JJbvf2G2
	 lb/Ow3ggSIUV9KVmuSECn/byKwP99C6qGIcB8QU2LDlT9e/lCc58/8Pr7RZGQU/QFhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796087709;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=876wJrTJrhmrMvxxLuykNCzsn2jOEzV57hXwoJnDzfk=;
	b=l5uMRC865qy6uK+kXCXQRH6r9br+YxrtO6wKLeqikjTc1y5gQEbYssT216gadu3cmoq8
	 idbTNFdNXcjVuS91Z0cT29QDXltdzoO7AL5VtiLJyE3hHSn2hh45/HqgzDgnC00TL2IcE
	 tBpZdaXZRJG/PKAldnwwqn7F6fVz4l/bPHRZBqcyVmB6CGGANhyD3f+ct2vpasWSEgljR
	 10JF/4/Im84d1rA0HijAoLk9Fr74QCRvVvItRgsK63HW1CCalOLkXAp7U1r5gk8MFfu+Q
	 IbuBLN3296s/r53nNAW9mya5Y7f/L0XnDKUq79f/HJVIwJ3X2ngnLOy53Ta8ib0Hk9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=bur.io;
	spf=pass smtp.mailfrom=bur.io;
	dkim=pass header.d=bur.io header.i=@bur.io header.a=rsa-sha256 header.s=fm1 header.b=YfeicPHq;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=hKBt1eeO;
	arc=none smtp.remote-ip=202.12.124.156
Received: from fhigh-b5-smtp.messagingengine.com (fhigh-b5-smtp.messagingengine.com [202.12.124.156])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AF90606A31A
	for <linux-btrfs@vger.kernel.org>; Tue,  1 Dec 2026 01:15:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AF90606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=bur.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bur.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bur.io header.i=@bur.io header.a=rsa-sha256 header.s=fm1 header.b=YfeicPHq;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=hKBt1eeO
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.stl.internal (Postfix) with ESMTP id CBB297A051C
	for <linux-btrfs@vger.kernel.org>; Mon, 30 Nov 2026 20:15:07 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Mon, 30 Nov 2026 20:15:07 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bur.io; h=cc
	:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1796087707; x=
	1796174107; bh=876wJrTJrhmrMvxxLuykNCzsn2jOEzV57hXwoJnDzfk=; b=Y
	feicPHqp0xiSa1ksPyVXIhx17bj+Pc/1q8mt4zNtTRFEknDQ/CyQJ11feZwfze/Z
	sG2cItfYxNEZ4o/Gend2v9VGGPhylxIZ38PJ80QMoPpva8eoIb9in50L99uT73LE
	dY8QzN0eu8xBEqMZye3cD85fos/SscSoTLUvyBGpLH8Cy7e4RMXRgfyWPHzU64xy
	V2uxtPigot9EronxWRfOXyyyhsVOnELoVRVk6TzAerDv7dyX4Klr8cS6DCipaYMY
	suWSjfeYC8rVRpQayWo8hpF+wAwcDTUqHeUoOqXWlsjaci9K5QDixtzeqWfcDpBZ
	N1Nyr7JKWx12GODNrV/zg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:content-transfer-encoding:content-type
	:date:date:feedback-id:feedback-id:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm3; t=1796087707; x=1796174107; bh=876wJrTJrhmrMvxxLuykNCzsn2jO
	EzV57hXwoJnDzfk=; b=hKBt1eeOCUcPFSORhzOYJZOt8dpv0xSby7V5WExF7tJc
	86C8wcerXpn47WVLWVLwXkqKqXAzTMU4WqvIW93s3zI8PGLzr9Om1N80rvGyPA9n
	k7+mNTzMSdF3Spux/AcL2Sbu6rqQp2qNbAfXT9DS28SbKb7i4rONyucGYPYvoayG
	keHE2Am+kDVOlJ+RJiDTwI7uRNigcrLqoFmiSCeduJ9/moIVF4dGgdvyAR4Iujid
	Gu2IQhP/02qV0sHTp88l+UGAn0fAs6uURA6roSB+wOAvt7cYrL1MdWsoNfIEalAd
	UdWlx11Q1Sl2ZOk29aE5VI3YUlNR9KO66XJVCdrCiA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bur.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796087707; d=bur.io;
	mf=PGJvcmlzQGJ1ci5pbz4=;
	rt=PGxpbnV4LWJ0cmZzQHZnZXIua2VybmVsLm9yZz4=;
	s=fm1:rsa-sha256:AD0gsPSYJVq+dZKtBu5MFwJQzUQFrantOo6jeA4J6BQP8TE
	bk2cUcChyamKBYZpEbPObdD13gvq737sWFqrG5Oolg9p2AoMiE7BXd5m161ON58L
	v9lTS6k1kSP/b4xQfW0i2WFvxfD89TqaRxw0s7HgwsDiZJZWKFV5FU+0lx+FlrLw
	QJkHo+MIfQsP3iKRqJRiyx0HLYGyAjYLP9uDNd6cg4VuElTm2J7JDSp5PMqsD0mk
	JQlJWmHuqMx7EEFb/IQ458/y86+DoN/D6cuSkYCSkqWPSK9mTQCG8KqWJLi5p6u4
	Mj7fRz5eWW7QY58s/Z1jY7Zyv0mAc/ngz60lCmQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=content-transfer-encoding,date,feedback-id,from,in-reply-to,
	message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:KUIVEVIZwAZMVq5ch8t28rrzB1b88m43WYWovgTycs8=:5CZfajxon1733Pq707asHTYO8DdPk6NJulxIza0h5UI=;
X-ME-Sender: <xms:mx8Oa0LXckEzMDObWYk_K7VqNs3Gy2v6_rSK8vlWIkiFeS7-399TeA>
    <xme:mx8Oa6KStpClyzAzF2-PHFfzk1BNdb5sbhYPUuCayxLOfV54a8q8TcArsCA97cePg
    UtRAjuCHIvbKIvFeaE2q_JLBhbzy2SUBBS3g1u4mSa8PoC1YRdO9ucXkA>
X-ME-Received: <xmr:mx8OayXxGoNqyyLU0KI7bVSwTpQPfBLy1SG_a5iM7hEc-J3ociA9EwsY>
X-ME-Proxy-Cause: dmFkZTGTHwSrHizP1IJX5VhFOVfUoS8C3Df7eOGjWCRhCxZvYh2xqb/pemYNF5eIEhf9qm
    HrfgCYOvabAiAC+8tYYcahZYwTCrA7jcDbwYdOxdcvBs2lkJ2Id7908CiPjT38OHoiO9vL
    gieSod8fMm0jFvcJDvdeeM2vDJKxJkfcX6bWATeYJmM/LTReTReZ0ZA7s7Q6jrP4iIFCoM
    ZFSTDYa6kPpboMsviCGttqJz1DlLuqpu6vo5dUWcI8IZPBwQHWdmn1cY9v0blR95dUuEjx
    GZrRyYzz1/oAwaEVbpseOZghExTaf6iT7OaxHaLuI9HbsMthE1EhcU/cyGLT4QJIMpKhmX
    4jfFXwe6v+9fGlHR8DPu7UXYKnoCcltWrk68xRKvk+/a/2cKPi72HwtaX/kJ2aQysimHnA
    uy09vrA2Ekn6IUjJJXjuhOrZZTpVstxDOBjR7P658/AUvkASIwnuFD4cVabPbeY3pbe96x
    kOGzNpN7r8s7AmWmyYj4bzVJyls3YhBPrAGJ+Qi/BEeYR44R8Pr1Fs4iFExEePHJ7r9Fb/
    F+Yzgl7yxnWn8XY69LZzo+ZkuoYAziBGa5KU5P61kT5cYPI79fTLzBVkA7yBmGCkv7yHyR
    vqOFO98UNGvLsdxKkg0yObw8lnjypJa2He3tpwhKrWuunzqYu2qaJob4CfWQ
X-ME-Proxy: <xmx:mx8Oa8gzFpNcq911I54WekXoT4syaCLgQqiws6MPUzYQEzOvszauCA>
    <xmx:mx8Oa985IKkJX51bAL3LMlkc56J0bG_z3k3OCPvHoaBOb9R95Qyuxg>
    <xmx:mx8Oa2Dp4k9a6WLEWt9yireQb3XJgV3uPnw9aUR7bCZ4USDl8noewA>
    <xmx:mx8Oa6JQXiEtO2JuEn1-hH_OM4lDZPOrSH-FvANptSbl6Nv9W6vcqA>
    <xmx:mx8Oa-J5etFVllFGYdblehl3IrwEeNL_PkG203eeZKbfJamtA4CMDMI5>
Feedback-ID: i083147f8:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 30 Nov 2026 20:15:07 -0500 (EST)
From: Boris Burkov <boris@bur.io>
To: linux-btrfs@vger.kernel.org,
	kernel-team@fb.com
Subject: [PATCH v2 1/4] btrfs: scrub: release the commit root paths before pausing
Date: Mon, 30 Nov 2026 17:14:31 -0800
Message-ID: <dbc558bd43d422ff84806e6bd2e6b145540c500b.1796087540.git.boris@bur.io>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <cover.1796087540.git.boris@bur.io>
References: <cover.1796087540.git.boris@bur.io>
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

Since commit 1dc4888e725d ("btrfs: scrub: avoid unnecessary extent tree
search preparing stripes") scrub keeps sctx->extent_path and
sctx->csum_path across the stripes of a block group, so the paths are
also held across the implementation of scrub pause in scrub_simple_mirror()
and scrub_raid56_parity_stripe().

Both use searches that set search_commit_root and skip_locking to true.
Meanwhile, the transaction critical section is exactly what issues a pause.
So if we populate sctx->extent_path/csum_path with nodes from a commit root,
then pause, then complete a commit critical section, those nodes refer
to the previous commit root, by construction.

These nodes could have been cowed and thus unpinned by the conclusion
of the transaction. It is generally not safe to refer to nodes from old
commit roots.

Therefore, we must drop these paths across pauses to ensure that after a
pause we do a new search in the current commit root. Otherwise we would
need to block the commit on the scrub which is obviously unacceptable.

This issue becomes particularly nasty with dev-replace scrubs which can
then try to use an invalid reallocated eb to populate the new device.

Fixes: 1dc4888e725d ("btrfs: scrub: avoid unnecessary extent tree search preparing stripes")
Reviewed-by: Qu Wenruo <wqu@suse.com>
Signed-off-by: Boris Burkov <boris@bur.io>
---
 fs/btrfs/scrub.c | 24 ++++++++++++++++--------
 1 file changed, 16 insertions(+), 8 deletions(-)

diff --git a/fs/btrfs/scrub.c b/fs/btrfs/scrub.c
index c8da03e14094..1a721623813f 100644
--- a/fs/btrfs/scrub.c
+++ b/fs/btrfs/scrub.c
@@ -418,8 +418,16 @@ static void __scrub_blocked_if_needed(struct btrfs_fs_info *fs_info)
 	}
 }
 
-static void scrub_pause_on(struct btrfs_fs_info *fs_info)
+static void scrub_pause_on(struct scrub_ctx *sctx)
 {
+	struct btrfs_fs_info *fs_info = sctx->fs_info;
+
+	/*
+	 * These paths are populated from the commit root without using
+	 * commit_root_sem so they are not valid across pauses.
+	 */
+	btrfs_release_path(&sctx->extent_path);
+	btrfs_release_path(&sctx->csum_path);
 	atomic_inc(&fs_info->scrubs_paused);
 	wake_up(&fs_info->scrub_pause_wait);
 }
@@ -434,10 +442,10 @@ static void scrub_pause_off(struct btrfs_fs_info *fs_info)
 	wake_up(&fs_info->scrub_pause_wait);
 }
 
-static void scrub_blocked_if_needed(struct btrfs_fs_info *fs_info)
+static void scrub_blocked_if_needed(struct scrub_ctx *sctx)
 {
-	scrub_pause_on(fs_info);
-	scrub_pause_off(fs_info);
+	scrub_pause_on(sctx);
+	scrub_pause_off(sctx->fs_info);
 }
 
 static noinline_for_stack void scrub_free_ctx(struct scrub_ctx *sctx)
@@ -2204,7 +2212,7 @@ static int scrub_raid56_parity_stripe(struct scrub_ctx *sctx,
 		return ret;
 
 	if (atomic_read(&fs_info->scrub_pause_req))
-		scrub_blocked_if_needed(fs_info);
+		scrub_blocked_if_needed(sctx);
 
 	spin_lock(&bg->lock);
 	if (test_bit(BLOCK_GROUP_FLAG_REMOVED, &bg->runtime_flags)) {
@@ -2350,7 +2358,7 @@ static int scrub_simple_mirror(struct scrub_ctx *sctx,
 			break;
 
 		if (atomic_read(&fs_info->scrub_pause_req))
-			scrub_blocked_if_needed(fs_info);
+			scrub_blocked_if_needed(sctx);
 
 		spin_lock(&bg->lock);
 		if (test_bit(BLOCK_GROUP_FLAG_REMOVED, &bg->runtime_flags)) {
@@ -2492,7 +2500,7 @@ static noinline_for_stack int scrub_stripe(struct scrub_ctx *sctx,
 	/* Extent_path should be released by now. */
 	ASSERT(sctx->extent_path.nodes[0] == NULL);
 
-	scrub_blocked_if_needed(fs_info);
+	scrub_blocked_if_needed(sctx);
 
 	if (sctx->is_dev_replace &&
 	    btrfs_dev_is_sequential(sctx->wr_tgtdev, physical)) {
@@ -2837,7 +2845,7 @@ int scrub_enumerate_chunks(struct scrub_ctx *sctx,
 		 * -> btrfs_commit_transaction()
 		 * -> btrfs_scrub_pause()
 		 */
-		scrub_pause_on(fs_info);
+		scrub_pause_on(sctx);
 
 		/*
 		 * Don't do chunk preallocation for scrub.
-- 
2.56.0

