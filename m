Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.130
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796625858;
	b=HOhMnLOQl5PFOf02nv+IC6eUiq5qHiJcXluqNGj5aOKvwOqlVf8qZE6JcGcyghbgIhJR
	 5dGWIIMcckpiFIZUSaiDXEawo3ou6qhuz/5QcwyXbswFacCwbG6C9JM+WTcmulxYtvK9U
	 nhpcZAhGx4SUimiA++Uwa0ff/lcGhUohOMEojSPVRJcpCZip1IeJqNjZRMeOBVZcOqZAU
	 gSfKfSn/fERUfDuoRcVID10I4lcY9PkqTzwoKkCLeSYDjR5WrXRxQShvwxhIMqGW8uR1N
	 JAwrAQi1YUxsjRNcKYUlrf6S19XBaNJ0pzA0iin+DGICZqHcTBwAIJhdoWNAD0EyOCg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796625858;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=l1lOvHIGn3bfbA8Cmrv/qne2axYU+Jd/0gFhg1NCliw=;
	b=yGizsFBd/x0R7YDK6UbQjH2wo0kAYzvQEgOPgH883pkNbv2v9nz/DY8LN1ifyGQQ/VT7
	 8ubJxgCP3ymR2+voGEQ/CwZJKosGyu2AI6zJyVEfKtWFCvZqN0NA4oJerd9XU9v+q7jTt
	 NAMaAydazcnpklD9/qxYG1Byeq/JX/oUURVuegBAI/xXZ0q0jZQ+hS9kb/IgzUjFGixFN
	 Npr8bfnYHOEKXh+ycP+B+DuxSjvN8u9Qy13sRSLyNhCfqHS1ZsEacRxT0BBEIsdGdYwpF
	 h6FIaGuhodTFjzmhoIyXMu6h+y7wFK/bxMvdjsaEkbxVBYmktTJ/OommFCr7UbziuzQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=huvA1CIg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.130
Received: from mail-yx2-f2.google.com (mail-yx2-f2.google.com [74.125.224.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43DD4606A31D
	for <linux-btrfs@vger.kernel.org>; Mon,  7 Dec 2026 06:44:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43DD4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=huvA1CIg
Received: by mail-yx2-f2.google.com with SMTP id 956f58d0204a3-67ec6215f4bso1262227d50.0
        for <linux-btrfs@vger.kernel.org>; Sun, 06 Dec 2026 22:44:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796625857; cv=none;
        d=google.com; s=arc-20260327;
        b=R+JoshiYpppGPW08/jA+2kIsUG/eqnJEVF49/yP5fYLdQ4u46j1xNsOlqc31xy/tFn
         bkrRmetlc8LqWANrxHSev0vN1ZmACTv0qYRXxSZt1HlYavYvc3g8MaprjmIlAK1jqsKE
         nTJGD9Kxb6XdG0BcMtEp60FijQj+H0r0drTzXsG1NC/taH82J3boc3cxNvq7J+2Cd0dR
         DP6ieiWIEqEgC177e4X/58q0Qy70NKXGDIRTlz3lUnIXDve4cTLGj2eWjklecbO2jrb7
         OeAvpeFniqAEEuOuzHL5T6wD/OuxlTrae6za/BL4y6QP3nVeriAGlTI+EqbJZC8DRrR8
         Jp5Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=l1lOvHIGn3bfbA8Cmrv/qne2axYU+Jd/0gFhg1NCliw=;
        fh=KmFjKixD4DUm8X9pg4JD9VPOtaVYGmDIHKqO5m3qeY4=;
        b=svQbFPdGt17CZiI7ekjpwiDXLcKc33szF8uczmAFAh/jTz21XbnrBBML6iYsP9NQlB
         58J3c5thHNrYfEe23U1nig2fLkSfX2JRjunyTHh97ZbKZ/Nx8h+vmTGSxb2PDB3inA6r
         wWdRfWAzQZt9t4O2SyUU/xZoXut4G82Wtbu4mlaM/MxjiOk+jBUT3IN75tQF2BYEyCLJ
         jUkPr9az+q0MU0UeybXQGGB5gHpcdjveC3ecigrW3SE65X5P7u7F6LJ5ZKpp1aWwK8Oz
         ZgVw6WkwVOsKDsQsyvKClowd4Ax4HdP0dScu7ogLgk0Fn5Y6799b/fdxtNh6o//8818E
         4A9A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796625857; x=1797230657; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l1lOvHIGn3bfbA8Cmrv/qne2axYU+Jd/0gFhg1NCliw=;
        b=huvA1CIgQg9p8W0pAnVY2EuXWljDu0Kn8W9QlMgZLyqan5uNs3goBvnwevsPhd6lP1
         Ath6W+xySmPJbg1HOYbDABwZcDcsiYiIiHt4Pcd1f7EJCy+zygMbbXSyvRga6RPVaU6T
         XCccwiACocQhHhoDtlBuONkZZ4/hul/gWhhha5DqkX/9m0+UXk0uKP8J6Yoxz/NOun9s
         PBbPE9lxCxzJMB+vgy/pUSzP3VMydcRG3TguquL4Alo7Qcet8Q33L7d1YLLAXX+urCEH
         hAiw4nEqgFzfG4GKvCtAMzIa/HKlr38A/H0Duue08biC6MIhRE1tD11vHDUt5mp1I8PS
         FRCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796625857; x=1797230657;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=l1lOvHIGn3bfbA8Cmrv/qne2axYU+Jd/0gFhg1NCliw=;
        b=CRqLScZq8Uo0BSGZW4EOwaaGp+pn5JCj/871UlQFOhlbGD3lu0mvu+VW3OeXGywrpb
         GTSibD84bG38EkwE3jyQSPasdm/nTPWJqCDjcg++FnTG7b++KdKvHJVYIBkJrQPK+ovI
         dRIGHbSUdQMeh/mzRkSgQx6E6M9h5ObRGxMfWUO4w6QSrzwN+m6nROcZF5tdvjx4V321
         /SCR44pS2sGjLrIVqATXlagHy5e4FI9/NKU7sAqULqpS2IAUuMFEfI++iWJ6Vh+u3Xee
         /ytsvQooRgeOZ87lPfhq6qxvAeJt09+GNs2ngYOpfvK4EgL6J+KhwkAEfQwX+wImBh5o
         FIHA==
X-Gm-Message-State: AB4q+uHiI4QVobep+mQJ3ewt1O04cTyJPRet+tZt/Xp3pbj2/tF3/5ro
	sWKeU0qgSKUhMGglHUHvMeUJlPMR09ogLQ3ZDE8EKzrWiM4zs6xPmvFcDEDlv3o4v9bjGkH4cqM
	+T2ePvjl1FF1CxiefwG6qc5+uPYprWVwu8LZvMYSkhngeUjY=
X-Gm-Gg: AZFdTZco9Ht1rT8hGl+MtAkHgWY/VMlHT9QcZFSZo90HkQgnkXJ8QhuSVDm8QUfn6hy
	M3t5/qp/zAQvFNx8YrsPKBnzIVulk8mv6nOxL72PiFIPN0c/PidnW/ZLzWIgRlAbW+SLWNBN7wg
	YKJpjiEcB+XMdLyWqYI8Jyg7Pgb1zMpdORQHMCYo5BUKQUAUcydXQavtlRB75d7GBzsuRGmkuT1
	sT8ICN+tiuAcd0//UV4/EugBh2YjvQrzMkBv8xtDaok+q9o1TR6JsxGI9ZbUQP20sgK36X1O8pf
	pBHOQD60vZ3tEIao9i9AdvCY3IgJKJECiLPokDqcYGHVkdZPxtMzb4N2cXpmndhX7LfSBjplZpL
	YBwGGDVqU/DHTpq7M0meuYs+zJo25Y1v/TNG5Qu0gRixGhEAAr0XYQk4XxdG11qyaslPADuTKEG
	zoZc+bCBnPs+iJ7XnTG34OfyJhO0TeO+mgjAG7Le8ruJuFJmIPhc1RPrLfIQZDWLFllBjNfwZTp
	og+iFDz2CtnBwsgGW2n76mAOsRb0rI=
X-Received: by 2002:a05:690e:a45:b0:67c:2984:5b64 with SMTP id
 956f58d0204a3-67f6ec5e5f8mr3551524d50.51.1796625856794; Sun, 06 Dec 2026
 22:44:16 -0800 (PST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <ec6d89c8443c906939f472483bfb17027803f39b.1796621784.git.wqu@suse.com>
 <a2b1fd21-3369-47c3-8b2b-8652ce45f55f@suse.com>
In-Reply-To: <a2b1fd21-3369-47c3-8b2b-8652ce45f55f@suse.com>
From: Yifan Deng <cucdylandeng@gmail.com>
Date: Mon, 7 Dec 2026 14:44:04 +0800
X-Gm-Features: Aa3M54out1GhNMvpST-Ze9RZplfgqh4EuOIGVHhud5xKd86V_45ATgtM6DUwAOI
Message-ID: <CAK7HTmKFQNTBAD0A4bSaXiw67C0t80VZ8cZ_rB=5qbxDoZzOcQ@mail.gmail.com>
Subject: Re: [PATCH] btrfs: qgroup: do not leak reserved space for quick_update_accounting()
To: Qu Wenruo <wqu@suse.com>
Cc: linux-btrfs@vger.kernel.org, aisec@cuc.edu.cn
Content-Type: text/plain; charset="UTF-8"

Hi Qu,

Thanks a lot for the quick fix!

I applied this patch on top of mainline v7.4-rc6 (292ac9b693fa) and
verified that both the leak and underflow cases from the original
report no longer reproduce across 3 trials each (0/6 warnings).

Tested-by: Yifan Deng <cucdylandeng@gmail.com>

One small request: could you please update the Reported-by tag to use
my legal name "Yifan Deng <cucdylandeng@gmail.com>" instead of
"Dylan Deng"?

Also, regarding the diamond qgroup hierarchy check:

> The sequence inside qgroup_try_excl_account() would be:
>
> - 0/5 added to qgroup_list
> ...
> qgroup_iterator_add() has ensured the same qgroup won't show up in
> the same list twice, so no double accounting.
>
> In this case, Sashiko is just incorrect.

Actually, Sashiko's concern on a diamond hierarchy does happen in
practice, though for a slightly different reason than single-walk
deduplication: quick_update_accounting() calls:

  qgroup_try_excl_accounting(fs_info, dst, qgroup, sign);

which starts its BFS from @ref_root = dst (e.g., 1/1), not from src
(0/5). While qgroup_iterator_add() prevents 2/1 from appearing twice
inside this single walk from 1/1, it does not check whether 0/5
already or still reaches 2/1 via an alternate path (0/5 -> 1/2 ->
2/1).

For example, when 0/5 -> 1/2 -> 2/1 and 1/1 -> 2/1 exist and 0/5 holds
an 8K pending delalloc reservation from qgroup_reserve(), 2/1 already
carries that 8K. Assigning 0/5 -> 1/1 then walks {1/1, 2/1} and adds
the same 8K onto 2/1 a second time; later btrfs_qgroup_free_refroot()
uses qgroup_iterator_add() from 0/5 and only releases 8K once, leaving
8K leaked in 2/1.

I empirically tested all three diamond (0/5 -> {1/1, 1/2} -> 2/1)
modes on both unpatched mainline v7.4-rc6 (292ac9b693fa) and v7.4-rc6
with this patch applied, and observed the same failures even without
snapshots:

1. Add-relation rsv leak (rsv_add_leak):
   With 0/5 -> 1/2 -> 2/1, 1/1 -> 2/1, and a pending 8K pwrite on 0/5,
   assigning 0/5 -> 1/1 causes umount to hit:
     BTRFS warning: qgroup 2/1 has unreleased space, type 0 rsv 8192
     BTRFS warning: qgroup 2/1 has unreleased space, type 1 rsv 65536
     BTRFS warning: qgroup 2/1 has unreleased space, type 2 rsv 16384
     WARNING: ... close_ctree+... (fs/btrfs/disk-io.c:4603)
     BTRFS error: qgroup reserved space leaked

2. Del-relation rsv underflow (rsv_del_underflow):
   With 0/5 -> {1/1, 1/2} -> 2/1 and a pending 8K pwrite on 0/5,
   unassigning only 0/5 -> 1/1 releases 2/1's rsv prematurely while
   0/5 -> 1/2 -> 2/1 remains, triggering underflow warnings on 2/1
   (562949953421313) at qgroup_rsv_release() (fs/btrfs/qgroup.c:100):
     meta_prealloc: have 0 to free 16384
     meta_pertrans: have 16384 to free 81920
     data:          have 0 to free 8192

3. Persistent u64 underflow even with excl == rfer (excl_u64_underflow):
   With 0/5 -> {1/1, 1/2} -> 2/1 and 81920 bytes exclusive in 0/5
   (2/1 already starts at 98304 / 0x18000 due to setup double-adding
   0/5's initial 16384 node, with INCONSISTENT=0), unassigning
   0/5 -> 1/1 drops 2/1 to 16384 (0x4000). Unassigning 0/5 -> 1/2
   then triggers both unconditional WARN_ON()s in
   __qgroup_excl_accounting() / qgroup_try_excl_accounting()
   (fs/btrfs/qgroup.c:1527,1528 on vanilla v7.4-rc6; :1532,1533 with
   this patch) and wraps 2/1 rfer/excl to 18446744073709486080
   (0xffffffffffff0000) with INCONSISTENT still 0, persisting on disk
   across umount and remount.

Note that this diamond DAG issue is pre-existing when excl == rfer
(inherited from __qgroup_excl_accounting() since commits 9c8b35b1ba21
and 429d6275d501), and with this patch the rsv part also applies
when excl != rfer. It is not caused by this patch (your fix
completely solves the single-path excl != rfer leak/underflow from
the original report). I am happy to either file this as a separate
thread or test a v2/follow-up patch if you'd like.

Below is a minimal standalone C reproducer (run each case on a
freshly formatted and mounted loopback mkfs.btrfs image):

  gcc -O2 -Wall -Wextra -Werror repro_diamond.c -o repro_diamond
  ./repro_diamond /mnt rsv_add_leak && umount /mnt && dmesg
  # also: rsv_del_underflow; or excl_u64_underflow + remount + query

=== repro_diamond.c ===
#define _GNU_SOURCE
#include <endian.h>
#include <errno.h>
#include <fcntl.h>
#include <linux/btrfs.h>
#include <linux/btrfs_tree.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/ioctl.h>
#include <unistd.h>

static void die(const char *m) { perror(m); exit(1); }
static uint64_t qgid(uint64_t l, uint64_t i) { return (l << 48) | i; }

static void qctl_wait(int fd) {
    struct btrfs_ioctl_quota_ctl_args a = {
        .cmd = BTRFS_QUOTA_CTL_ENABLE
    };
    if (ioctl(fd, BTRFS_IOC_QUOTA_CTL, &a) < 0) die("QUOTA_CTL");
    if (ioctl(fd, BTRFS_IOC_QUOTA_RESCAN_WAIT, 0) < 0) die("RESCAN_WAIT");
    if (syncfs(fd) < 0) die("syncfs");
}

static void qcreate(int fd, uint64_t id) {
    struct btrfs_ioctl_qgroup_create_args a = {
        .create = 1, .qgroupid = id
    };
    if (ioctl(fd, BTRFS_IOC_QGROUP_CREATE, &a) < 0) die("QGROUP_CREATE");
}

static void qassign(int fd, uint64_t on, uint64_t s, uint64_t d) {
    struct btrfs_ioctl_qgroup_assign_args a = {
        .assign = on, .src = s, .dst = d
    };
    if (ioctl(fd, BTRFS_IOC_QGROUP_ASSIGN, &a) < 0) die("QGROUP_ASSIGN");
}

static void show_2_1(int fd, const char *tag) {
    struct btrfs_ioctl_search_args sa;
    struct btrfs_qgroup_info_item info;
    struct btrfs_qgroup_status_item st;
    size_t hsz = sizeof(struct btrfs_ioctl_search_header);
    uint64_t q21 = qgid(2, 1), rfer = 0, excl = 0, flags = 0;

    memset(&sa, 0, sizeof(sa));
    sa.key.tree_id = BTRFS_QUOTA_TREE_OBJECTID;
    sa.key.min_type = sa.key.max_type = BTRFS_QGROUP_STATUS_KEY;
    sa.key.max_transid = UINT64_MAX;
    sa.key.nr_items = 1;
    if (ioctl(fd, BTRFS_IOC_TREE_SEARCH, &sa) == 0 && sa.key.nr_items) {
        memcpy(&st, sa.buf + hsz, sizeof(st));
        flags = le64toh(st.flags);
    }
    memset(&sa, 0, sizeof(sa));
    sa.key.tree_id = BTRFS_QUOTA_TREE_OBJECTID;
    sa.key.min_type = sa.key.max_type = BTRFS_QGROUP_INFO_KEY;
    sa.key.min_offset = sa.key.max_offset = q21;
    sa.key.max_transid = UINT64_MAX;
    sa.key.nr_items = 1;
    if (ioctl(fd, BTRFS_IOC_TREE_SEARCH, &sa) == 0 && sa.key.nr_items) {
        memcpy(&info, sa.buf + hsz, sizeof(info));
        rfer = le64toh(info.rfer);
        excl = le64toh(info.excl);
    }
    printf("[%s] flags=0x%llx 2/1: rfer=%llu (0x%llx) excl=%llu\n",
           tag, (unsigned long long)flags, (unsigned long long)rfer,
           (unsigned long long)rfer, (unsigned long long)excl);
}

int main(int argc, char **argv) {
    int mfd, ffd;
    char buf[65536];
    const char *mode;
    int is_query, is_leak, is_uf, is_excl;
    uint64_t q11 = qgid(1, 1), q12 = qgid(1, 2), q21 = qgid(2, 1);

    if (argc < 3) {
usage:
        fprintf(stderr,
                "Usage: %s <mnt> <rsv_add_leak|rsv_del_underflow|"
                "excl_u64_underflow|query>\n",
                argc > 0 && argv[0] ? argv[0] : "repro_diamond");
        return 2;
    }
    mode = argv[2];
    is_query = !strcmp(mode, "query");
    is_leak  = !strcmp(mode, "rsv_add_leak");
    is_uf    = !strcmp(mode, "rsv_del_underflow");
    is_excl  = !strcmp(mode, "excl_u64_underflow");
    if (!is_query && !is_leak && !is_uf && !is_excl)
        goto usage;

    mfd = open(argv[1], O_RDONLY | O_DIRECTORY);
    if (mfd < 0) die("open mnt");
    if (is_query) {
        if (syncfs(mfd) < 0) die("syncfs");
        show_2_1(mfd, "AFTER_REMOUNT");
        close(mfd);
        return 0;
    }
    qctl_wait(mfd);
    qcreate(mfd, q11); qcreate(mfd, q12); qcreate(mfd, q21);
    if (is_leak) {
        qassign(mfd, 1, 5, q12);
        qassign(mfd, 1, q12, q21);
        qassign(mfd, 1, q11, q21);
        ffd = openat(mfd, "f0", O_RDWR | O_CREAT | O_TRUNC, 0644);
        if (ffd < 0) die("openat");
        memset(buf, 'C', 8192);
        if (pwrite(ffd, buf, 8192, 0) != 8192) die("pwrite");
        qassign(mfd, 1, 5, q11);
        close(ffd);
    } else if (is_uf) {
        qassign(mfd, 1, 5, q11); qassign(mfd, 1, 5, q12);
        qassign(mfd, 1, q11, q21); qassign(mfd, 1, q12, q21);
        ffd = openat(mfd, "f0", O_RDWR | O_CREAT | O_TRUNC, 0644);
        if (ffd < 0) die("openat");
        memset(buf, 'B', 8192);
        if (pwrite(ffd, buf, 8192, 0) != 8192) die("pwrite");
        qassign(mfd, 0, 5, q11);
        close(ffd);
    } else {
        qassign(mfd, 1, 5, q11); qassign(mfd, 1, 5, q12);
        qassign(mfd, 1, q11, q21); qassign(mfd, 1, q12, q21);
        ffd = openat(mfd, "f0", O_RDWR | O_CREAT | O_TRUNC, 0644);
        if (ffd < 0) die("openat");
        memset(buf, 'A', sizeof(buf));
        if (write(ffd, buf, sizeof(buf)) != sizeof(buf)) die("write");
        if (fsync(ffd) < 0) die("fsync");
        close(ffd);
        if (syncfs(mfd) < 0) die("syncfs");
        show_2_1(mfd, "BEFORE_DEL");
        qassign(mfd, 0, 5, q11);
        if (syncfs(mfd) < 0) die("syncfs");
        show_2_1(mfd, "AFTER_DEL_1_1");
        qassign(mfd, 0, 5, q12);
        if (syncfs(mfd) < 0) die("syncfs");
        show_2_1(mfd, "AFTER_DEL_1_2");
    }
    close(mfd);
    return 0;
}
=== EOF ===

Best regards,
Yifan Deng
