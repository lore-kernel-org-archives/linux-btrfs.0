Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796692001;
	b=5MrLjFMCPF+Y0c55aIHRHvzu1NqxojiEiuFyWmel0S6wZaBogEZZA5x41R8jJZnB+ndB
	 INfGzktEDUe6B1ehdJ0Qshxq3FIFcJf3Hpee5wA66wdAMw6LpvzPxR6uuCWubao8ny50Q
	 Tj+yOX/VKHjfVopsQQtL8+YMFj3qAohfVRFm+8ERjzW0aGZN3yOgCzocdqBerSxnA1PO4
	 4goiZ0EONUmEAX9Wtij7FLb3BP/LuBiwXMgEcl/od//nUT/MXZ10CNgCDB+ABOlF94lxI
	 rLb6+64cvHTubFxM2lIMTZHXCczVT0E4Bguw7V1yda3HjFRzIgv+0rPElA2LHogx9FA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796692001;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qIaGGaqQZdA3bV0VGZzgdOgo3JsKZ/GAqGQjvPRc9kk=;
	b=tUy0YWHnIOqixZN/bkey1zDZ9zK2F4qT/v0lTrNC4cophnZ1kgtLnzsEPRpvpZU51XlJ
	 dRlLWZbBgPWeQQ0KEBYCOEuzRo3I5b8HXn8ONi05IEIZKVoxJVE4YK0MG7L8DOjwS0VUT
	 CkcciFvqEdXuxgWxLU1cSE2Q2bqJTueWBt93iZtkdXgCrmSFYQcQq7WO6PfgdvHJhb118
	 Z6m4r7Jm1RNgj4DWdE4ti4tbVcwl490YCC/ETy+RAIKmYTtiAPQ0bc8ah9bNxzJPsQcBF
	 Va/bOT+AhcYsofdw1mKndnSev2YFIPBM5ylhbnyQf8nyR/qqbQR736I5Fmc7kmNR1/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pXM+wEbi;
	arc=none smtp.remote-ip=74.125.231.130
Received: from mail-oo2-f2.google.com (mail-oo2-f2.google.com [74.125.231.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 250E6606A339
	for <linux-btrfs@vger.kernel.org>; Tue,  8 Dec 2026 01:06:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 250E6606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pXM+wEbi
Received: by mail-oo2-f2.google.com with SMTP id 006d021491bc7-71ad760fdddso1053670eaf.1
        for <linux-btrfs@vger.kernel.org>; Mon, 07 Dec 2026 17:06:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796692000; x=1797296800; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qIaGGaqQZdA3bV0VGZzgdOgo3JsKZ/GAqGQjvPRc9kk=;
        b=pXM+wEbi098KNX22e4zADC4EaKJEk9w4arYn7puv9wsyXUXtYEkwUjzehr9gb38KZE
         1xQsOW4Ly1XIgRIwfBTUvt0Dzd8Jy1z/cGyZxn93PSoV1j4TAhe+jVK5q8qohfFkE0oR
         kg+MOwrufP5LbqxNCQClx6jUDuY+SZuPLgjOMC3fUrnWapKcsh5FR58DJKBy4C+cv642
         8RwwPP8ve7jvtho+DhQ3Pnax28YYl6nWddjGdXS3vym5Ke2qE8hRop2qmmk5BZ6ZrG2R
         nQ3ST9ZjooTSrTO742DjYlXlnrTBiQAisu2qUtHvQdaNCyJtxoV4gXMWLvNydwHlZ37P
         Sk3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796692000; x=1797296800;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qIaGGaqQZdA3bV0VGZzgdOgo3JsKZ/GAqGQjvPRc9kk=;
        b=dTSLhCfz2d9rf5OgZMFlFMaatTxR2lJKrtiZ0Z/ATSDOKQvJ4Ksfr7pJFDtF9p90pC
         5ezPDtnBBqaHp5wSRRNywOULVCTwgBt2UW4HsJa49+LmWfOi53kwDVN1Dn7OdudbBNYs
         jI52UaOhMAPVJWkv1cUsiNaU0Hr1luXtxpYSRqsg2wSUwJL0WHyQ0OqUjBn/8iHKDCy2
         WEdjDbjmetSETBqKKqPgMJJNrlss1vi3/z+u1tE3eR1E0ZVO0ZvzNIFOcfHPFpzb86kq
         K3dnR70VOcJVgE3+51l172o9FD+Bdbb9bWZ6593ODGPX+cb2+zIpMZaoRDaF4VkpcNnR
         caTQ==
X-Gm-Message-State: APuU4Z+0px879oNjibKOFfSrjO8C/iky8vhLgjYXj5pEysPOv9qHgLNT
	rRTQ8mmYG+g6tKZzXafvfTLeLuH847FEnj/XpG+5IQP2xFL4TrJb0UYfMYSsDJ4L
X-Gm-Gg: AZFdTZeG1e4Nd07wAkkhor9nhzQT3pleb5ngu0MLm1xiOKX68t2a9jdV2EUCchUbKxS
	m8WQgEF63EgdVYIVFoP0ALCw/GdKPDu52vlc9Vq3vS8qT6UNjYTStU3Xv2EnxdNJ4zt2KClQqh5
	kF2x1g6R5gCmtzao/D2Z4in9wPDkGIdHVWJupQT4aNklXRIfjKTKH8OQBzYA8gs1Xsp+so4uNcB
	MRn92VDD3NoIZZctr8gVLS8FOxagifOyoyerj4E5kJLetFSdP77YXkvVNuxWt8GOfpN3R55o1lt
	dWS2nqrqfzWiuSfTVi/BjS4G3DURqdY2VO76uTkrIx6iKwPJ55O1tCfIWePWlwivjDESYzBq8LF
	h1P/V+iyf7itfE8J5dLObNhz73YPdvLvRDb32iy11ofXYHhxSQD52lhcYwLaQSpQqkQgQVHuGcB
	ilQV3jwMpfpCR3sVnecqpzNqxzxBw15/KSUzhc+1NmdPlgz6cFcmM8iK7iPGH0Hxt7tq5DG3jLs
	yM41zBhKiVVnsH7KEjphJpRLqVdOAtZ6zKMhjnnYlRhYbQdBvaMqW55wBDnxoisrrh1oY/xirQw
	r23QUxfwmvKbx+rbeR2J9YI=
X-Received: by 2002:a05:6820:8594:10b0:719:204c:fae2 with SMTP id 006d021491bc7-71bf203dc11mr6756274eaf.28.1796692000110;
        Mon, 07 Dec 2026 17:06:40 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:7::])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71bef14b2b4sm11676968eaf.13.2026.12.07.17.06.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 17:06:39 -0800 (PST)
From: Leo Martins <loemra.dev@gmail.com>
To: linux-btrfs@vger.kernel.org,
	kernel-team@fb.com
Cc: David Sterba <dsterba@suse.com>,
	Chris Mason <mason@kernel.org>,
	Filipe Manana <fdmanana@suse.com>,
	Josef Bacik <josef@toxicpanda.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 3/3] btrfs: refuse NOCOW writes after a filesystem error
Date: Mon,  7 Dec 2026 17:06:00 -0800
Message-ID: <be5b44413ae89cb08271cac3743633b5ca15a8a9.1796691770.git.loemra.dev@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <cover.1796691770.git.loemra.dev@gmail.com>
References: <cover.1796691770.git.loemra.dev@gmail.com>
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

The first write into a preallocated extent writes its blocks in place,
with an ordered extent of type BTRFS_ORDERED_PREALLOC. When its data I/O
finishes, btrfs_finish_one_ordered() still has to mark the range written
in the subvolume tree and insert the checksums. A fast fsync can log the
range as written, with the checksums attached to the ordered extent,
before that.

If the transaction aborts at that point, the ordered extent fails and
the subvolume tree still has the range as a prealloc extent, with no
checksums in the csum tree. The blocks still belong to the file, so
keeping them out of the free space cache, which protects a logged COW
write, doesn't help. A later write to the same range waits for the
failed ordered extent to complete. Then its writeback, or the write
itself for direct IO, finds the prealloc extent without checksums,
passes the NOCOW checks and overwrites the logged data in place:

  fast fsync            ordered extent completion   later write

  wait for I/O to X
  log X as written,
  with its checksums
  sync log, return 0

  ------------------- transaction aborts -------------------

                        join fails,
                        X stays prealloc
                                                    NOCOW write
                                                    into X

At the next mount, log replay marks X as written with the logged
checksums, which no longer match its data, and reads of the fsynced
range fail checksum verification.

Make can_nocow_file_extent() return -EROFS once the filesystem has an
error. Writeback then fails the range, as all writeback does after a
shutdown, and direct IO falls back to COW, so the logged blocks stay
intact for replay. The later write waits for the failed ordered extent
to complete, and by then the filesystem has an error: either the
transaction aborted, or the ordered extent set the error itself because
a fast fsync logged it.

Refuse NOCOW for every extent type, not only prealloc extents. After an
abort, the cleanup destroys the aborted transaction's delayed refs, so
btrfs_cross_ref_exist() can miss a reference that only existed as a
delayed ref. If a range of a NODATACOW file was cloned in that
transaction and the clone was fsynced, the log references the shared
extent, and a NOCOW write to the source would change the data that log
replay gives the clone, with no checksums to catch it. The cleanup runs
in another task, and it destroys the delayed refs only after the error
is set, under locks that btrfs_cross_ref_exist() also takes. So test the
error after the lookup: if the lookup missed a delayed ref that the
cleanup destroyed, the test sees the error. A test before the lookup
could pass just before the cleanup runs.

After an error, ordered extents can't join a transaction and fsync
fails, so data written back then can't become durable. Writeback fails
the range rather than falling back to COW, which would only allocate
and write new extents for data that is dropped anyway. No write that
was reported as durable is affected.

This depends on "btrfs: fix loss of fsynced data when ordered extent
completion fails".

Fixes: 487781796d30 ("btrfs: make fast fsyncs wait only for writeback")
CC: stable@vger.kernel.org # 6.10+
Reviewed-by: Filipe Manana <fdmanana@suse.com>
Signed-off-by: Leo Martins <loemra.dev@gmail.com>
---
 fs/btrfs/inode.c | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/fs/btrfs/inode.c b/fs/btrfs/inode.c
index aa3888a896aa..e79603259ad9 100644
--- a/fs/btrfs/inode.c
+++ b/fs/btrfs/inode.c
@@ -1841,6 +1841,31 @@ static int can_nocow_file_extent(struct btrfs_path *path,
 	if (ret != 0)
 		goto out;
 
+	/*
+	 * After a filesystem error, a synced log can reference this extent in
+	 * a way the trees in memory don't show, and a NOCOW write would change
+	 * the data that log replay restores. A failed PREALLOC ordered extent
+	 * that a fast fsync logged leaves the range PREALLOC in memory. If a
+	 * clone (reflink) shared this extent with another file that was then
+	 * fsynced, the cleanup of the aborted transaction drops that file's
+	 * delayed ref.
+	 *
+	 * The failed ordered extent makes sure the error is set before it
+	 * completes, and later writes to its range wait for it to complete.
+	 * The cleanup runs in another task and sets the error, or has seen it
+	 * set, before it drops the delayed refs under locks that
+	 * btrfs_cross_ref_exist() also takes. So test the error after that
+	 * lookup, not before: if the lookup missed a dropped ref, the error is
+	 * visible here.
+	 *
+	 * Return an error rather than 0: nothing written now can be committed,
+	 * so writeback fails the range instead of allocating new extents.
+	 */
+	if (unlikely(BTRFS_FS_ERROR(root->fs_info))) {
+		ret = -EROFS;
+		goto out;
+	}
+
 	if (args->free_path) {
 		/*
 		 * We don't need the path anymore, plus through the
-- 
2.53.1-Meta

