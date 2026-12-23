Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798032770;
	b=JES4VYriGYH3lePLF041EuCoF8qJGdd0EBYE6b71TdWN09KRewnkMkDPf0PoCxeojyM7
	 dObLoJEDB1HlPtm6syKeYuSQWKNII7KuiEYOczUw943g7derIM6yHN7oUjqAgHWONaXLZ
	 mgFweQKiSggN1nLwgwM1YZf3ng5jpO+jhDWqDj3untJzn3ECNP0QGUor022/3vrLLodR5
	 V1joQCjMA3homeU8lI6pIgRVBe11/6fSCx11w6a+swWdrd64tkqEJjKjTv4HenWN0JQUV
	 ir+3Gsgf0v58Ue+HXjsYM8t6o0GXoeItVl5DzYGWxaj38t5Rvkc3wqY1ULnjuFFM5bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798032770;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=x/u2GjAyb2kFC3vVJMhQH7OqamjA5Ue/d7rRT45IXqA=;
	b=yiwdS9DadreS+kkd8y4jmyt/JZ5tTsFXhnqkTg6lRqgptozEIjICejTT1ApS5mSNmgTF
	 K8qAYjzz6AM5ngtCzwlg++m2UkIeoGS1L98sbnGQJxPlZnQnKe+eAlrsOWoGaW6KYV8NK
	 KI7SFhCYKbcy31P4KScbVt8bRksDwu4kN53gYkb03yZZJqVeFLqccRnimwEOE9+cybtbB
	 LiAqVC/gjidoM5uKdZL52Lmt1epuZeujKG5RT+1fFuRcmiEB5GGi/p3DkPYgD52rnG48t
	 NkadbC31xpFryVT2nImlxXwL9ghO11YnefhRsrrjD5R8EsMyOKQS62tSU5Q6CV+HR1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0wVxBtrp;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22704606A31A
	for <linux-btrfs@vger.kernel.org>; Wed, 23 Dec 2026 13:32:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22704606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0wVxBtrp
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3bbb040e424so947252a91.0
        for <linux-btrfs@vger.kernel.org>; Wed, 23 Dec 2026 05:32:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798032769; x=1798637569; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x/u2GjAyb2kFC3vVJMhQH7OqamjA5Ue/d7rRT45IXqA=;
        b=0wVxBtrpGZRr1dRjKZTVrtMePvh3H/VY1OpCqFU6Xj06kgN1CQLVARueONQ8ZEGh6e
         0HLnduBJdmHbfzQ2svrj6CoFIyuvakBfy4u0cPlxC3uj13cODMZByeRv0x8GVsWYLaAc
         1bWjq0Sz4v+kNF/2rWi6IZw4hQBOH0sPij3CYWuuOOAQ8Ask6WHguPr6TYgYjZFu7t9k
         X2Bg0fC4Ukabui/PdLvmGwouOB8o5Ih8PYsI+8tricO1J6lxDLYAKN1ppPgcnxla8AsK
         WKHv4d7+8UnA+CtoeQV59h7HoYaSlxOiOhASb4dISYmVFmRn4Ld6PlyKBnT68QpnZOqi
         b1kA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798032769; x=1798637569;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=x/u2GjAyb2kFC3vVJMhQH7OqamjA5Ue/d7rRT45IXqA=;
        b=vEwI0vTVNcb5Q+l2OixLVcIdMY0nw+kdiuELcunEweaMb3E4y76rUqNbXBQ6kGHSPk
         Ni32uvAHrcM9e+jjdRwYxGDahYpyWusZt43R3ps8/IF/rkJDG1OVgy1xnzwUu75T4LR0
         AEtrIzbT2jFdcY6G4JojRpkjKM6c1AWkuLAMvgwDeYUAU1+xPaaL2v9K1qUmihRdvTdf
         NNUnisjLtzdI7yhR0yGprbOw0VkyMmG9cBfK1OTcPn7mr6dH4fSVpRIYqqhrbIW9Onz/
         E2FvvbhEE/kImozZqNc9fP6nJ7UdkbCKTmphcol/eLJKUD40Ea5gPd2pTWp45xUz3mBG
         gbCw==
X-Gm-Message-State: AB4q+uGRtz+/YdDKNayp3vnds2ViakE0TxEsmnJcnBqdXJgP/sGnNiiQ
	hMoLzd2GsfQU1yGx6qfqA/3Rp767ZYPCOSCuswKwtKpctlt3TdGs6ardMgf8GCFD
X-Gm-Gg: AZFdTZccJOhpcjNvs778OUSnDxDUx19Qe6WKSwH9jJiIt58lCg7bxLHcc2/ALzoHzXJ
	jLEwzHZxR0tqBVgnH6ZAuwkfXAGLFg+OZ8xbfclpuo94HB0XnVtCH6xUqZGt5mXFq6e6TFSQJd/
	pYabgxnd/3ddWzToih5eCpGjO5VfC2mQuDaDFRFdPIddRwgvuqHfHqjg41y2qeFqt0A6Yh4rUzM
	bUnbHcWF9ZcjZ0Er3s2yNPq8yPHLujzDP3tDeKtu49RzoGnOUXdoSRF3BRz+2tvQSVOoOsXJdZA
	rw9M3OCG+OsIJKwv6V6c+rzA5c442i0eWM/FYZQOk3ht7tIpdrgmTkXSEpLwPMsp3Ue96IO81Pp
	Rznyn2EHS2hdcE2SSObdmT7Y5VUzYAEzBzH9AnN4thEezLJhxdKUchOQ53dyeuvaiTFZvlfWiko
	26+A5vaGE3JtzGD7eJ0PUMqUf/x7tLAL1bF62fM3tnttq1EXXAcsQu4RYJf1xltcDF5RPU47zpa
	oiYzAVMY6A+vPhaX38HMWUiclPvwBTZ5MT+Pe3eDKc6LaAXyanIbBDfPodE0sbRvJyMWlk4CPb1
	dfznwgvy8b5ix5To1JsNs0DXcrgnWHY0o+AtwY5Sw7y+22dN6g==
X-Received: by 2002:a17:90b:4b03:b0:3b9:b417:f78c with SMTP id 98e67ed59e1d1-3bbbb7d20fcmr4557786a91.42.1798032769281;
        Wed, 23 Dec 2026 05:32:49 -0800 (PST)
Received: from localhost ([117.144.16.170])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6fb3441asm18489094a91.5.2026.12.23.05.32.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:32:48 -0800 (PST)
From: Teng Liu <27rabbitlt@gmail.com>
To: linux-btrfs@vger.kernel.org
Cc: Teng Liu <27rabbitlt@gmail.com>,
	David Sterba <dsterba@suse.com>,
	Chris Mason <mason@kernel.org>,
	Qu Wenruo <wqu@suse.com>
Subject: [PATCH v2] btrfs: balance: fix single-value limit filter skipping eligible chunks
Date: Wed, 23 Dec 2026 14:32:44 +0100
Message-ID: <20261223133245.412104-1-27rabbitlt@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222141609.288577-1-27rabbitlt@gmail.com>
References: <20261222141609.288577-1-27rabbitlt@gmail.com>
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

The btrfs-balance(8) manual documents limit=N as equivalent to
limit=..N.  With fewer matching chunks than N, the two forms can
produce different results.

An AI assistant identified this mismatch during source review and
helped draft the fix and reproducer. The reproducer was verified on
Linux 7.3.9 in QEMU.

The balance limit filter supports two forms sharing the same u64:

	union {
		__u64 limit;
		struct {
			__u32 limit_min;
			__u32 limit_max;
		};
	};

with BTRFS_BALANCE_ARGS_LIMIT selecting the single-value form and
BTRFS_BALANCE_ARGS_LIMIT_RANGE the range form.

During the second pass of __btrfs_balance(), the limit_min filter is
applied unconditionally under the assumption that limit_min is 0 unless
the range form is used.  That assumption is wrong: on little-endian
machines limit_min aliases the lower 32 bits of limit, which
should_balance_chunk() decrements for every chunk that passes the other
filters.

For example, with -dlimit=10 and a filesystem having a single eligible
data chunk:

1. The first pass counts one matching chunk;
2. The original limit is restored before the second pass;
3. should_balance_chunk() decrements limit from 10 to 9;
4. Reading limit_min yields 9;
5. The check count_data < bctl->data.limit_min evaluates 1 < 9;
6. The chunk is skipped and balance returns success without
   relocating anything.

Run the following as root.  Each limit form gets a fresh filesystem
containing one data chunk:

  work=$(mktemp -d)
  mnt="$work/mnt"
  mkdir "$mnt"
  for limit in 10 ..10; do
      img="$work/data-$limit.img"
      truncate -s 2G "$img"
      mkfs.btrfs -q -d single -m dup "$img"
      mount -t btrfs -o loop "$img" "$mnt"
      dd if=/dev/zero of="$mnt/file" bs=1M count=1 conv=fsync
      filters="profiles=single,convert=dup,limit=$limit"
      btrfs balance start "-d$filters" "$mnt"
      btrfs filesystem df "$mnt" | grep '^Data,'
      umount "$mnt"
      rm "$img"
  done
  rmdir "$mnt" "$work"

On an affected kernel, limit=10 relocates 0 out of 3 chunks and leaves
Data, single, while limit=..10 relocates 1 out of 3 chunks and changes
the data profile to DUP.  Both runs have one eligible data chunk.

Use a helper to check limit_min only for range filters, and handle
data, metadata and system chunks in separate checks.

Fixes: 12907fc79818 ("btrfs: extend balance filter limit to take minimum and maximum")
Signed-off-by: Teng Liu <27rabbitlt@gmail.com>
---
Changes in v2:
- Use a helper and separate checks for data, metadata and system chunks,
  as suggested by Qu Wenruo.
- Regenerate the patch from the commit to correct the malformed v1 hunk.

 fs/btrfs/volumes.c | 33 +++++++++++++++++++++++----------
 1 file changed, 23 insertions(+), 10 deletions(-)

diff --git a/fs/btrfs/volumes.c b/fs/btrfs/volumes.c
index 4cd9033320f7..64faa5418532 100644
--- a/fs/btrfs/volumes.c
+++ b/fs/btrfs/volumes.c
@@ -4384,6 +4384,16 @@ static int balance_remap_chunks(struct btrfs_fs_info *fs_info, struct btrfs_path
 	return ret;
 }
 
+static bool chunk_limit_min_filter(const struct btrfs_balance_args *bargs, u32 count)
+{
+	/*
+	 * The single-value limit shares storage with limit_min, so only the
+	 * range filter has a meaningful minimum.
+	 */
+	return (bargs->flags & BTRFS_BALANCE_ARGS_LIMIT_RANGE) &&
+	       count < bargs->limit_min;
+}
+
 static int __btrfs_balance(struct btrfs_fs_info *fs_info)
 {
 	struct btrfs_balance_control *bctl = fs_info->balance_ctl;
@@ -4524,16 +4534,19 @@ static int __btrfs_balance(struct btrfs_fs_info *fs_info)
 			goto loop;
 		}
 
-		/*
-		 * Apply limit_min filter, no need to check if the LIMITS
-		 * filter is used, limit_min is 0 by default
-		 */
-		if (((chunk_type & BTRFS_BLOCK_GROUP_DATA) &&
-					count_data < bctl->data.limit_min)
-				|| ((chunk_type & BTRFS_BLOCK_GROUP_METADATA) &&
-					count_meta < bctl->meta.limit_min)
-				|| ((chunk_type & BTRFS_BLOCK_GROUP_SYSTEM) &&
-					count_sys < bctl->sys.limit_min)) {
+		/* Apply limit_min filter for each type */
+		if ((chunk_type & BTRFS_BLOCK_GROUP_DATA) &&
+		    chunk_limit_min_filter(&bctl->data, count_data)) {
+			mutex_unlock(&fs_info->reclaim_bgs_lock);
+			goto loop;
+		}
+		if ((chunk_type & BTRFS_BLOCK_GROUP_METADATA) &&
+		    chunk_limit_min_filter(&bctl->meta, count_meta)) {
+			mutex_unlock(&fs_info->reclaim_bgs_lock);
+			goto loop;
+		}
+		if ((chunk_type & BTRFS_BLOCK_GROUP_SYSTEM) &&
+		    chunk_limit_min_filter(&bctl->sys, count_sys)) {
 			mutex_unlock(&fs_info->reclaim_bgs_lock);
 			goto loop;
 		}
-- 
2.56.1

