Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798192456;
	b=ERv1pe2D8LpFyT1OkfSologvnP/iJu1wxvpMbIZ3grOegv2PVl2bhHBsRk+X+l1XP36s
	 oDhysKo1LeTJYn8hG3n/L+NAecFtW/aXrBRBhcPvjIJWdVhbJcvxFUlCWiU4f0LQlwdGW
	 5GisEMJUBI7ct0XlaMaj92xs3Nc253giutsDAKQalB6fBc7jbe+WEiM70w9TOAL6jxzqS
	 i6ILTIkaISFhO7SkC4/I2iZNPILNI1qcaD4FPtg/rtzA4vjx5T4Aep9iEC198/M9pvT63
	 uBzH2IDkgFv2UsEPdbp+o4FcLALtOQFGCg2bpM2JCpnt+Xo8dHFUfrqvV486QKrJbIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798192456;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Gb/BkE2nRYMZkkE7bvaybGr3su8+PT7gLStqmbFThb4=;
	b=pwFDFZiNC9J6OpotOnsKDgshRVWKKj1Cd7ZmJc91+JUFJK9jZ/U1ztQ+s7EsCfCyMDYt
	 c20uAY2hbRYrEOXaWWT7mwDJJQjoNeJ88pU+Y9baAw9nS6LlHWAe4YWachoKSwV38lGjg
	 o03kHWLNRLT8XjgYficRvDvotv3y9N+cWWKE2rkyggBwNhvuD7WxpKywY/AVF0xukEwmj
	 Y/xLCJsbGUhvtkdKt+TxAdAss0cPns6rujW9JoeKat/6M5aTpGvcNHXMPE4XuneNgkP1i
	 958dygyLPrNYZ05x+AQ5hWqNmeN9KKqQKlu54Z2eaNXbZlV61Nn6ycnd62yUzSKlSbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AS8eokVC;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3553606A31A
	for <linux-btrfs@vger.kernel.org>; Fri, 25 Dec 2026 09:54:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3553606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AS8eokVC
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38ab8092b33so5492705eec.1
        for <linux-btrfs@vger.kernel.org>; Fri, 25 Dec 2026 01:54:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798192455; x=1798797255; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Gb/BkE2nRYMZkkE7bvaybGr3su8+PT7gLStqmbFThb4=;
        b=AS8eokVC+65Yeja+lfEw9zXPKK6ONE0igec1vwIGCz0e7d8opQMLTKcVTQo29DwECS
         EjVjTtrw5IqapCfPScLV6pp+ZncO5y6B8UtDTFu+yaW8Z9zAqjPjuY915khWb/DA20Af
         2XFJwpe9MNkgAq7gco8D4MPrF94Hv31E5zG4vj+9/LI23SSXFLawPHdZsz5Rcswg/W9+
         LXmihI+HaGO/NSIYl3HeyDknPcPRaGGZF2HsB7uhUUT2ySwnuYjw/eSyYZFkMI6rY79f
         +qF5bES0RZeaQ+qqhR460+/Uz9Z73TTRINi3Pi6hC3gbhjSoqphWBWXeg7vEVDdyGYgE
         hnsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798192455; x=1798797255;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Gb/BkE2nRYMZkkE7bvaybGr3su8+PT7gLStqmbFThb4=;
        b=UedCgRLpEG9zlYIwwuRsc28dVL5B1FeKzt+ngcebbh0tsMuEg25XO/KE687opVEwF0
         hrbSLNhH5+AKCSJ5AG1EDpexNWgmujYizjW5qtzXQg0pDKEGuQqiQ4EK+vWkxOt/FVTf
         8zp5ias/AnQty3/IfO32cX/KXtHzdzBnUC9ETVhAyK5aRLc/7QNtTGejQNZdpI2hjjUe
         rTRxhwY0Jkc7xU5K7GAMG0McETIcf+YlJAX8BgkMBdLnCJ8WBnzGc5TPpUI6g/8GfbEn
         wWiu3ZJxzbTe7aXe/NCF4oe4ur04IquA5c7DlemQzZTQb0h4zAmlUIvR3Ih836iGHoWL
         jlBA==
X-Forwarded-Encrypted: i=1; AL+hErG2SphQKjXb6Zk9HU5qn1CqYWH4l/wGXW8dhXWOwO8bkHqV77oB63vY9chyd6F7XpxfB5La3J+POjQk5g==@vger.kernel.org
X-Gm-Message-State: AB4q+uEZdaqQlRcUq8B923xiUglSp7A6tbsllgN4Sl58SmdX1go4Uax2
	n0IVRqs5YX4Y0QSUQHD7nswVgOVCFAThULAA0ZU42jDqvuAJzegbckq9
X-Gm-Gg: AZFdTZcz5UA6T8M+01yIIds3/oDOwQc2AgAy7bp9+/Or4l5LCDFfWPXtg8GL46qllk9
	QRinv7BQjGsDpC1jypRFuNZPqoIgipAt++HTLP5YfGf8Dl1Ea31vqzxQJglNrk78jf3aXHleeDd
	aIp/kdOj0QhOnnDv7b0v4oy9/R9Q4Cyh+zvQ8wMBwTBl1XwzuEAnhWbA22aJVf7GQf4ShM4N2IC
	RoIXh+MqoRHIrrnRMOC1qwc4tCGumkCxX875FeojOcJGXk9EImJHs5Xfowv3Ipr9Nnv8+mfqUI/
	FVEWF2GEDpOVWXU/zEg0FPLL784OwTp32i2JeXxv5w2aN/wNE+WMVMHgEyIh0UHI948I/XbvSSw
	pjcvnuA54erRT8ugoKa932NMAHLedxNR66Z7SKQpx5yz6U992pZikceWdB+bnqoMS0dKj6qcfSx
	GcL2N3ZZdyGItQ91kgiXKcUwsmZX81IiQxakd8TWm1Z6V8T2xx+xqX0/y4Pyj2Do1wWdvP5zIb+
	aw+Pjqb22UBwQH0kvEV3Uql2DNnWd6lPyABcgnMwI2clMZXYGhaMKZz1C0YLKL78acT1muL8c+4
	THqFq5hqpHj95JgdQLl8q+ERuq5mydTyyeNnhGIeVa9uCbHbg9TdWjLUZxj6aA==
X-Received: by 2002:a05:7300:2148:b0:38d:1c2:d945 with SMTP id 5a478bee46e88-38d01c2dae6mr14749560eec.17.1798192454770;
        Fri, 25 Dec 2026 01:54:14 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d217346eesm13647388eec.2.2026.12.25.01.54.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 01:54:14 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: David Sterba <dsterba@suse.com>
Cc: Chris Mason <mason@kernel.org>,
	linux-btrfs@vger.kernel.org,
	Vineet Thakran <vineet789thakran@gmail.com>
Subject: [PATCH 1/5] btrfs: fix BTRFS_IOC_GET_CSUMS returning a positive value on success
Date: Fri, 25 Dec 2026 09:53:47 +0000
Message-ID: <20261225095347.238549-1-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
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

btrfs_ioctl_get_csums() reuses 'ret' from the last btrfs_search_slot()
or btrfs_next_leaf() call in the main loop. Those functions return a
positive value when no exact key match was found, which is a normal
outcome of the search, not an error. Several of the loop's success
exits (a full output buffer, a pending fatal signal, or simply running
out of extents to report) jump to the done: label without resetting
that value, so the ioctl can return 1 to userspace on a perfectly
successful call.

Any caller that checks the return value with the usual "!= 0 means
failure" convention misreads a successful, if truncated or
EOF-terminated, result as an error. The already-written args.offset,
args.length and args.buf_size are correct and should be trusted
instead.

Reset ret to 0 at the done: label, which is reached only on success;
all error paths return through out_unlock without going through
done:.

Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---

Notes:
    Testing
    -------
    Kernel: linux-next 20261211 (7.4.0-rc6-next-20261211), arm64, KASAN
    (generic), KMEMLEAK, PROVE_LOCKING. Built and run under QEMU
    (qemu-system-aarch64, virt machine), 256 MiB btrfs image on a loop
    device created with mkfs.btrfs.
    
    Compile-tested with checkpatch.pl --strict (0 errors, 0 warnings).
    
    Test program: a small C reproducer that opens BTRFS_IOC_GET_CSUMS
    against three layouts and prints the raw ioctl() return value:
      [1] an empty file, query [0, 4096)
      [2] a 4096-byte file followed by a sibling file (so the next btrfs
          tree key in the same leaf belongs to a different inode), query
          [0, 8192), i.e. past the file's single extent
      [3] a 1 MiB sparse file, query [0, 4096) over the hole
    
    Before the fix (commit prior to this one):
      [1] -> 0
      [2] -> 1   <-- BUG: success reported as if an error, no -EFCSUM etc,
                      just a bare positive errno-looking value
      [3] -> 0
    Root cause: scenario [2]'s query lands past the file's only extent.
    btrfs_search_slot() returns 1 (no exact key at that offset), the loop
    backs up to the previous extent item, finds it doesn't cover
    cur_offset, steps forward again, and the next key in the same leaf
    belongs to the sibling file's inode. The code breaks out of the loop
    without resetting 'ret', which still holds the 1 from
    btrfs_search_slot(). It then appends the trailing implicit-hole entry
    (unaffected by ret) and returns ret=1 to userspace, even though
    args.buf was filled in correctly and the operation fully succeeded.
    
    After the fix (this commit):
      [1] -> 0
      [2] -> 0   <-- fixed
      [3] -> 0
    
    What is NOT covered: no live hardware or multi-device/RAID btrfs setup
    was used; only a single-device loop image. The scenario reproduced
    here (a search landing on a different inode's key within the same
    leaf) is one way to leave 'ret' positive; the fix (reset ret = 0 at
    the done: label, the single place every success path reaches) is
    unconditional and covers every other stale-'ret' path through the same
    label, not just the one exercised by the reproducer.

 fs/btrfs/ioctl.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/btrfs/ioctl.c b/fs/btrfs/ioctl.c
index 58ce10c6c857d..25acbc886cc17 100644
--- a/fs/btrfs/ioctl.c
+++ b/fs/btrfs/ioctl.c
@@ -5609,6 +5609,7 @@ static int btrfs_ioctl_get_csums(struct file *file, void __user *argp)
 	}
 
 done:
+	ret = 0;
 	args.offset = cur_offset;
 	args.length = (cur_offset < end_offset) ? end_offset - cur_offset : 0;
 	args.buf_size = buf_used;
-- 
2.43.0

