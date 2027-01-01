Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798807026;
	b=Q4Z/RbCMgV1OhnI9Vtk5zbr7OlMQfwC4ia3Ji5I5QXKTZsWwQnpyC5Wr0H3VvtqQdrZG
	 hStCKQujApcWdN3nQ8B/VVdr9pZqN1XUy9u9ui6EtQ/9oGVsVLyMcr35+1HTg0ui7y52v
	 NVEiOB0UFhleGHdr3ZfMfx43NYkyIsE2QB+v/dOj3CoTVeiYd9ENZ1GbFuJLsD/K2T5OC
	 X6IYUDmvi85mcPzPVKMIEYvExjTIHxmfqeeeKsSS3HJksT7cCJKMki9FNvbZXBnbkWWys
	 z3QlTSITQdhuvIIZItKHniqsmrJrCDczzKeXu0eGbhbVt4FkZ5uQ2/CQaZZAq6p/KiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798807026;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=vUW73ThLypgNt/QWy+PUtitxRkQvW0jMjPWwwgnBhHs=;
	b=WyP5TrWA3drnJhWYZuseE6vGDV0LRF5x537OrAH4ogYt2MOlIP0JMUWyI4giuR70qgTK
	 z0beQhpqrwyCczN5O5Dp16/4xFAZPCuQ1VH2UErHGhrVoRzBvm1bW8rvtp/GhojrlEQMg
	 XDR0cmPUERP8qy6YJG8oU7xLhtyoeCkL+d+WtJQG04LTpL6CQLy+rKJLhsu0vnA1Di1zX
	 jl5NIC+EYBY7LRqHol1HAa22BmNmu1Fy5mtEphw2SX3LVqLOVoQ/hsL45tIr+LIfagoL6
	 DHnDGTFLdJF3KmkFpCGfSStaq6JqXfyPNKQpyHOvo4IPKxBsKNSgb89mNaWL4xd1fsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VKSZYMJm;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B66B606A31F
	for <linux-btrfs@vger.kernel.org>; Fri,  1 Jan 2027 12:37:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B66B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VKSZYMJm
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bdd1aca78bso57064095e9.3
        for <linux-btrfs@vger.kernel.org>; Fri, 01 Jan 2027 04:37:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798807024; x=1799411824; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vUW73ThLypgNt/QWy+PUtitxRkQvW0jMjPWwwgnBhHs=;
        b=VKSZYMJm/fqIgenstRzJHrAA1HPpv6pqK3Hbwt7f8s7t3YZn7j8XxlJL3cGvuR92Ak
         v6KWLWXdavoFPZEjgX4knTj5X3eRRhnL4x95RIIhvfUh+EYQ5Ae3UDLNGI+5CksdqUYB
         2kijeY9pGY6Eo0RjMTP+zMNk3S0RNAoy8DOVRH5rIU5ceW7SFqm9S/a9TB78bWPjt5Xe
         +PJl5gkPZov+vz2h/m2T5EWGRCW5zpirkaNpjvBXLNJYLzN89d5HhhXYGCAczmEja76h
         1QhOyJqX7VI5kha8H13gFeRLtfTZxjbfvuXKRQfi03oHobscmvWmYboeXvFzuJ/ONdZc
         CvhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798807024; x=1799411824;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vUW73ThLypgNt/QWy+PUtitxRkQvW0jMjPWwwgnBhHs=;
        b=Hl5IwaI0miARbBUMfWq/SSeQX3uio4CEnzfhw8jO0L2+ciiO7fQPi07xiQ7FM5e7RQ
         gvM1sEAkay93IE/H3sLgd/KQZFaiSIanju1pEy8xH+DuLqwlKbvoe0IT18RtuVE+CRAJ
         nj/EtIaVzCi+XzrXOH8h8oi7xMLhrExZ021IBaZaeTX2522/HzRwnrv2KQ9rIi3KrXHZ
         /zbwQVyQSsg8uBIPyy1QbS4QaFVm7H1zpZN8VyZ95eIYDiIBBV+7GbBFFhMmw0nnl9CK
         WUzRR3TgRmOK6Z4brzL90yho7PGZj0ENGIQty4eCnMjVUtSBCGZdKpj6YiWYDXf0R/Tw
         JDmA==
X-Gm-Message-State: AB4q+uGLK2rE4Y9YEmVTIGciPXpMtRV/0K7NaqQFr/tCoNLm5D2EBlQW
	BX4OCSgwFqaiMnu9Mps6GxDX74EmGzZxpjo+Esu8LW/pljJpWRqzkQPWbwj0RYodV7U=
X-Gm-Gg: AZFdTZd4Z+Z5VqsReuoA8lzEVJILtNoGTwTnW6bj5ZeSs+Qi1hxJfhp1olALbE1RPFE
	wadFJCXIDru8nezQIC9kQXf4+BIVEjfDVmK5AZtHUQVJUQmGI1woFTPpmPhqcVGGKdflEL3HGG5
	vT7HIyhEla4mvtpWt9mbs48akUNBQ2RDFvTH0QBrVEGAyc3hSYz/P8yeRyHKxwsptiSD4Xr3+la
	BIa+oR+l8rkyvagy0XtKtA+pyEo/jp6zTM0nQEujIThF63GpH/+mN75CsO24RQ6vWyOq8eQT6oq
	3NZP2Zzl+raytAvSisZarja7vTMrcMsKr5yyFIGP0D/bGn2aN2Bib+ujY4vS2JkSLrhQR9wUa+c
	PRk5MMu/SsdgHw18gOBEYlFXyZcMhFhwAIcZCQ5XJmxsZShwoy/5RyqvatO1PC7uVmmKEbUz/x7
	a2WlVHURDSuOdBGJIj1HuDOCOGWHrr4bDIjZhkSL0QVDaxKE6LMRmsWeVV5i9gJEmztNb3LZwxS
	9ihx+JDAMIcQxPLsqLtHCNvWuo+WldeE4l4cP8jurMMEP4pUD7d72WjqfowR0d0zivuuVFdlQi9
	8/UfJSkXXrFPI/k82eU5TWkJvDHhtV7LsTUdBzL3xGhxLSD2nWZ/i0WbpmgVoPguyGTo4vCXwlT
	CdxZq8jDRNCO1KSE0ZlVTAFq/Rna+C5yWYw==
X-Received: by 2002:a05:600c:1381:b0:4bf:3b66:7039 with SMTP id 5b1f17b1804b1-4bf3b6671a1mr213738195e9.10.1798807023827;
        Fri, 01 Jan 2027 04:37:03 -0800 (PST)
Received: from localhost.localdomain ([176.234.115.77])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb101d0a1sm1015938805e9.5.2027.01.01.04.37.02
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 01 Jan 2027 04:37:03 -0800 (PST)
From: Eren Sen <contact.sen.eren@gmail.com>
To: linux-btrfs@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	Chris Mason <clm@fb.com>,
	David Sterba <dsterba@suse.com>
Subject: [PATCH] btrfs: don't skip a dir index key when logging a directory
Date: Fri,  1 Jan 2027 15:37:00 +0300
Message-ID: <20270101123700.35109-1-contact.sen.eren@gmail.com>
X-Mailer: git-send-email 2.54.0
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

log_dir_items() finds the first dir index key to log, releases the path
and searches for the key again. If the key was deleted in between,
btrfs_search_slot() returns 1 and the path is already at the next key, or
beyond the last item of the leaf. btrfs_next_item() then skips that key.

If another old dir index key follows, we log a deletion range that covers
the skipped key, and log replay deletes a dentry that nobody touched.

Since commit 30b80f3ce0f9 ("btrfs: use delayed items when logging a
directory") no concurrent change of the directory is needed: the deletion
can be a delayed item from before the fsync. With the files a, b, c and d
from a past transaction:

  rename a new file over a
  fsync the directory, while its delayed items are run
  <power failure>

b is gone after log replay, but exists with rescue=nologreplay.

Use the slot found by btrfs_search_slot(), and go to the next leaf only if
the slot is beyond the last item.

On an unmodified 6.18.44, with other tasks creating files, 2 to 7 of 1000
such operations lost a dentry. On 7.4, with an msleep(20) before the
second search, up to 299 of 300 directories did, and none with this fix.

Claude Code was used to double check the root cause of the problem.  This
patch was tested by the test cases it has written. Also Claude put together
the final email.

Fixes: 8bb6898da627 ("btrfs: fix directory logging due to race with concurrent index key deletion")
CC: stable@vger.kernel.org # 6.1+
Signed-off-by: Eren Sen <contact.sen.eren@gmail.com>
---
Also reproduced, with the msleep(), on 6.1.197, 6.6.167 and 6.12.124.
fstests was not run. I can send the reproducer.

 fs/btrfs/tree-log.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/fs/btrfs/tree-log.c b/fs/btrfs/tree-log.c
index a27fbee..094a097 100644
--- a/fs/btrfs/tree-log.c
+++ b/fs/btrfs/tree-log.c
@@ -4332,7 +4332,10 @@ static noinline int log_dir_items(struct btrfs_trans_handle *trans,
 search:
 	ret = btrfs_search_slot(NULL, root, &min_key, path, 0, 0);
 	if (ret > 0) {
-		ret = btrfs_next_item(root, path);
+		/* The path is already at the next key, do not skip it. */
+		ret = 0;
+		if (path->slots[0] >= btrfs_header_nritems(path->nodes[0]))
+			ret = btrfs_next_leaf(root, path);
 		if (ret > 0) {
 			/* There are no more keys in the inode's root. */
 			ret = 0;
