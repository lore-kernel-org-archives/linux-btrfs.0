Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796342213;
	b=15YLTd5ye6j2M/2CYmU5SsjaRn0uX/jZY4G1aFOg7J6mG2OSRHY2mttsfLKUogF5B5OQ
	 Nk1OxEQ48UbBjYJct45szkQlO4jzsUYPmn/UXenxBn5hVlWLDSsK0O81pczrO6nqnbYJr
	 b8MLbKIU+O6DMpUqqU2/dkyG/A2x5iXtjXqGcm07+kCVX1Jj1pN3q/WYosjUP5naO2f6k
	 +puDSUJZ9uUnbLu1cU9gkZeJYZMJt+ZkU9PrAByaWwHPK9nl3OgCebgEKmlsxe9uTrYQG
	 S2Vivup3ne1m0GQ7vZCYrcL/y6C9Gvx8Sicv7uak+7eHsJejrYlQVsfSYs347livOpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796342213;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TFGfRmeoX1/N6wJ3ZW8LxJOo1ISoZ5kJjVjp352VLz0=;
	b=JYbeKJXcQkqVtsf0CPYnqeHfZH9caq/GR8RGjxzDeBOONrBslm/Vc1uv3sV7FidA+Nbr
	 RU9yk79j0vrElMCOZFsLucg6IjWrhiOPOxqyrkjelxONRTX9AW59M64G8dOWAILf04K8A
	 nRDxm95Ywd3br4ZJel8xqJdtyF8VJKjaPXcSWDK/U48BoJxh/kpA3AT+CwG9iXfrqNca7
	 oKKpLuziMesbTST4IuFrABm2kaI2EWyW1LwRYTYTMA/JSd9IvuZEbA5iplU6ZxB5q7Fjs
	 +Pmtmnoxj9JwdKT4J5MEQHc1ejX+ERr7h74qqzedySDtlBm+Hc5C/SlUtKLnko0/6hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qIww9PdL;
	arc=none smtp.remote-ip=74.125.224.134
Received: from mail-yx2-f6.google.com (mail-yx2-f6.google.com [74.125.224.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCF59606A33B
	for <linux-btrfs@vger.kernel.org>; Thu,  3 Dec 2026 23:56:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCF59606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qIww9PdL
Received: by mail-yx2-f6.google.com with SMTP id 956f58d0204a3-67dbb2a2459so66673d50.0
        for <linux-btrfs@vger.kernel.org>; Thu, 03 Dec 2026 15:56:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796342212; x=1796947012; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TFGfRmeoX1/N6wJ3ZW8LxJOo1ISoZ5kJjVjp352VLz0=;
        b=qIww9PdLQmiulm/gbcSdnsfIWynBotl81xOcJlPqBfjV7567V1ZyIdxdNpTeZpo8ke
         oFawyjCg6UoMNCUVslIUaDrCv0mU7dyFrXQFyFH/7qFzJui7shUgnYBC38aLE1LSeEHB
         O71MRAurPzbgchSiAQVccSXNyrMmkgIB4ye1nAIxtgRmFAF2Ue+FZjeS8KUU7QfUesAs
         WmtlYIWdCKm58l50zWAcddORzXC/1kY3nZyCOkgVia5R9/+kORlst+hpazURCiJlmBeS
         sM0A66rXDGViAN1KY/rCybPQSkvVLR5bsKGuJKi21qWbuB5oJYSuvuPZpBTzFExhk+yJ
         OCsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796342212; x=1796947012;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TFGfRmeoX1/N6wJ3ZW8LxJOo1ISoZ5kJjVjp352VLz0=;
        b=o9pnvHFgkMWcHal6Y3v0rw8J3kQevxhOKCkIdTgWZVBXqbqnJe2qB5RKJrVuZVbLMM
         rP0D5m1QKdmuxyDbPDG52IuOOB/6RbR+CyotGx+XeRh7Twg6cs0exCO9+A/vfYfF1eHw
         B5eL35wrzdjOUaW7uJQOYZjkodln09WlXJH2HrYwxqaMB85oAtIPsFxTTvv8R10VFUet
         bG1Ki6VXfHmmXOfCGnmKJsQhKyCYc6Xx7h4+mXay8pRpQPgfCPrhJZz4yCRczNFuEhQl
         IvkPV3QcdVwRru2iY32IeT3/JRca7go5MvY4h5LVcUgrfjKlu94R/3EKBcNGuf5mL+42
         AlCA==
X-Gm-Message-State: APuU4Z8JIvnM3pPvFdTGJdxDXdQm7eav9zvBhyqrqBhpucHpxt9/GuBY
	cdH6VymjPjlv6ji8/yKA9kgvzXctBCk0Xaj3ryEcJmfLM+F2SZ7K2WEKPvX+GNtU
X-Gm-Gg: AZFdTZcngnyHVcoagoUrPb3fZSiIVXrsGy4ovdpml7zZ+z/IEFsyIAr8JR/DLIYdE4Q
	IdZtvbjFfw/RQAPRJtIb5jPTj/1knr2wwXSVFcfcCbKnEOQK3mZrl+uScJpCO09cAv1V1zwGO7L
	RrvgGMCx7p9C62rE7ro2Ml8Gm5yB4Q46xMOKezO7tPKV4eJO1AfCOTpt0j48UE9NzFQ9i+mdGGi
	1EV/yH5U/k4WsZLRkVJWDG6CDBxA9xks1rJaHvaUKu7RhA7i5Hxe6Wp6pcX45SB5auLwLKGiNEJ
	dcNc7E/zER/QLu0qIyVxpr1TaOMD3W6R0wr88pD3q7prIUxxbh7QiU3orMUHQqRZNwUzny0RlZY
	EMxpcIaOWAWUYBSIJjRym73rH2Kv/FvcLdn+zrGEwA/ArLamwDjM4FLetinmwCXenvaTZCjpTuj
	oDlNZvNHLkaPSjAyuhuMreI+fhZggvv/yB3i4yacVm+wcekQ8FNh5eJylDi6dIrjZW7D7jSCE9C
	Y9qz1xTCVHvz3J3GFRBSku1FgWGRTpLwgjQ0hzM4s13MHLwOaonJDZ6iU+eRu7r086W7Qn6wcv4
	XNyWmg31RC/BYsWzB1gb3FBE
X-Received: by 2002:a05:690e:1343:b0:67c:28fa:29b5 with SMTP id 956f58d0204a3-67f6ec67ffamr183195d50.37.1796342211966;
        Thu, 03 Dec 2026 15:56:51 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:42::])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67efe960420sm361174d50.0.2026.12.03.15.56.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 15:56:51 -0800 (PST)
From: Leo Martins <loemra.dev@gmail.com>
To: linux-btrfs@vger.kernel.org,
	kernel-team@fb.com
Cc: David Sterba <dsterba@suse.com>,
	Chris Mason <mason@kernel.org>,
	Filipe Manana <fdmanana@suse.com>,
	Josef Bacik <josef@toxicpanda.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 2/2] btrfs: refuse NOCOW writes after a filesystem error
Date: Thu,  3 Dec 2026 15:56:46 -0800
Message-ID: <78b8e7a21ebc02fb5f39c944617e9f33b7a3160e.1796341585.git.loemra.dev@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <cover.1796341585.git.loemra.dev@gmail.com>
References: <cover.1796341585.git.loemra.dev@gmail.com>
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
Signed-off-by: Leo Martins <loemra.dev@gmail.com>
---
 fs/btrfs/inode.c | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/fs/btrfs/inode.c b/fs/btrfs/inode.c
index c31b96082686..e6e76e3e4171 100644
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

