Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796654295;
	b=r1lBMDI+Je6cjodQwZXTiD/2gtVZADzsUCo89REqssXMVcvyBwIoJzuzFGYvVWIaneLM
	 xtoNcFrY9UvOGpB9CQDNQfo+b0N/rgzcm7V5xDROEIgmX61RK0k5MkwApMfenkWv3oAz+
	 XU/kwrY/ZZUHPIM6xH42fv2E8VfLKFaaKB/jCg55DdG4NeQ6BRRbjDSd77SUcXKDsbbj+
	 BEW7ud80vb6fu7KtJvI9dYt+5+8Yl911SERbE18K7jnd4TQ5fnE+55mxkcuNj7Ubtj0x3
	 R7sYpKfA+ICkGJpKsbJx8PvS9plFccj+iie2fdvWQCob+TRE6kPOAwPqEPa/zY9Ckkw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654295;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-ZohoMailClient;
	bh=GoJQAoYUZ0T2sbRGwSDyVYWiY9kBCYtVRzlwvnWltoE=;
	b=LXnaXydlxYMaW9FqsWwH+yI2NDWyQC8GRCUIM3rbAYxaIQwc07PwLW0VDli3j4GGnHz4
	 CGumMwu60FQKG7K6AqCvEPbLlU8FQfbF3wqb3BoXHIfr9t3dzsKVJVnKJBBHng5mY1Zdv
	 nXn3fFkMlq4k5UHHa9KG6NQSeExAUe7OO2MLRiVnVccCgNM1DXCeDSd57AcX/BwqSek2p
	 BfpvVQqHJYjVrRNhuznwwQ8SHu4i2Wmk2SViR4JOHeJYIxulVdb7zV9tKnyFxCMs+TUzL
	 vZYPBdEnZNlRvmSJJLpne+kkckq6dk7lx6Kk0eWzsa2letJYwxTIhqjWL5g/irvaLuw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.beauty;
	spf=pass smtp.mailfrom=linux.beauty;
	dkim=pass header.d=linux.beauty header.i=@linux.beauty header.a=rsa-sha256 header.s=zmail header.b=Dz3x5J1p;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.15
Received: from sender6-op-o15.zoho.com (sender6-op-o15.zoho.com [165.173.180.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFCC9606A31D;
	Mon,  7 Dec 2026 14:38:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFCC9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.beauty
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.beauty
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.beauty header.i=@linux.beauty header.a=rsa-sha256 header.s=zmail header.b=Dz3x5J1p
ARC-Seal: i=1; a=rsa-sha256; t=1796654290; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=biSnAHzMsYTBhHw+jN7PmPSEuAVaz5iVDjH7kOU146PUJCBrD+hQJTRAfe7mwvnlWRs8CuwI5P7ZBXtGFamqWHKKE7B05UBV1AEFID7KFqyc8PNYK6NRnN4/EzclJejnqXQ+TFQPvWCQtfqBCr0aVcwMSzA7NtG7fznLKC7mcco=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796654290; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=GoJQAoYUZ0T2sbRGwSDyVYWiY9kBCYtVRzlwvnWltoE=; 
	b=ZL75rxLl4wmmCylt8e0uMxqFShFO+RswR0emER8JBo2xEIGezd2fZBp7kYzGZwLUkH8xeZBdBUoBYQThg5TDAZct4Gp+Mj884xUQ6Cbx6fFMWk58JS65TJB/FAyonKTAoUpTOuQXLrn4qWOi6ry2sikxAWLj+eVtZ9hdSPK2YOk=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=linux.beauty;
	spf=pass  smtp.mailfrom=me@linux.beauty;
	dmarc=pass header.from=<me@linux.beauty>
DKIM-Signature: a=rsa-sha256; b=Dz3x5J1pCKIAXwfYt7r9a7R+zHpbwCPvk26djxngmQSzR+091GOtZqDggIIDuOZ8niLK/F+CDeBbGuLVPTG+Lj9G0+LFtx1npNJvJ05HUXjnE96YjGbEJtISUtVqOfpESCj2TUMl+EhQQEYbmyvKrfRGl13tXG16uDCCWZzb4a4=; c=relaxed/relaxed; s=zmail; d=linux.beauty; v=1; bh=GoJQAoYUZ0T2sbRGwSDyVYWiY9kBCYtVRzlwvnWltoE=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796654288207262.98878629722174;
	Mon, 7 Dec 2026 06:38:08 -0800 (PST)
From: Li Chen <me@linux.beauty>
To: linux-btrfs@vger.kernel.org
Cc: David Sterba <dsterba@suse.com>,
	Chris Mason <mason@kernel.org>,
	Anand Jain <asj@kernel.org>,
	Filipe Manana <fdmanana@suse.com>,
	Zorro Lang <zlang@kernel.org>,
	fstests@vger.kernel.org
Subject: [RFC PATCH 0/6] btrfs: support three-copy DUP on one device
Date: Mon,  7 Dec 2026 22:37:57 +0800
Message-ID: <linux-cover.1796633338.git.me@linux.beauty>
X-Mailer: git-send-email 2.52.0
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
X-ZohoMailClient: External

One intended use is spacecraft storage exposed to radiation-induced bit
upsets. A bit flip in stored data can remain latent between scrubs. With
two-copy DUP, a second error in the other replica of the same sector can
leave both replicas failing their checksum before the first is repaired.

The dup=3 profile allocates a third range on the same Btrfs member. In a
software fault-injection test, two data replicas had the same bit flipped
at the same offset. The read recovered the original data from the third
replica using the stored checksum, and scrub repaired both bad ranges.
This requires readable checksum metadata. All three ranges share the
member device and its controller.

OpenZFS offers a similar option on a single-disk pool. Its per-dataset
copies property accepts 1, 2 or 3. For example, zfs set copies=3 tank/fs
stores three copies of newly written file data on that disk. Btrfs lets
the user choose the data and metadata profiles separately.

The kernel uses the existing DUP mapping and repair paths. A RAID
attribute entry describes three stripes on one member for allocation
and space accounting. A three-copy chunk sets the DUP bit along with
bits 16 and 17. The dup3 incompatibility bit covers on-disk block groups
and saved balance requests. Creation and recognition require experimental
builds.

The six patches cover device replacement, the format, allocation in
fragmented space, inline file placement, mirror lookup after remap and
the metadata profile used to allocate and relocate the remap tree.
The btrfs-progs companion implements mkfs, balance and offline tools.
The fstests companion exercises scrub with two damaged stripes and
space accounting while DUP:3 and RAID1C4 groups coexist.

I'm posting the kernel patches first for feedback on the DUP:3 profile
and its on-disk encoding. The btrfs-progs and fstests series are ready.
I'll post both if there's interest in the proposal or if anyone would
like to try dup=3.

I compared this series with OpenZFS 2.4.99 (0d51cb602628) on the same
4 GiB partition of an NVMe-backed virtio disk in a four-vCPU KVM guest.
Btrfs used 16 KiB nodes and the same profile for data and metadata.
On these small filesystems mkfs.btrfs initially allocated 256 MiB of
metadata for DUP and 32 MiB for DUP:3. OpenZFS used one vdev with
ashift=12, compression off and recordsize set to the request size.

The table gives medians of four fresh formats per configuration, with
the run order rotated. fio 3.41 overwrote and read back 128 MiB files
using one direct I/O job, io_uring with force_async=1 and queue depth
16. Each job ran for five seconds after a one-second warmup.

                              Two copies       Three copies
Workload                      Btrfs  OpenZFS    Btrfs  OpenZFS
128 KiB seq read (MiB/s)      3,047    2,430    2,613    2,641
128 KiB seq write (MiB/s)       862      802      506      685
4 KiB rand read (IOPS)       40,124   28,343   42,831   28,725
4 KiB rand write (IOPS)      17,378   14,781    2,093   13,330
4 KiB sync write (ops/s)        149      286      141      271
4 KiB sync write p99 (ms)      13.8      7.3     13.4      6.8

The sync test issued 192 buffered 4 KiB overwrites, each followed by
fdatasync. The rate includes a final filesystem or pool sync. The p99
is the latency of one overwrite and its fdatasync. On this single-vdev
pool, OpenZFS uses one copy for its intent-log blocks.

The largest difference was in 4 KiB random writes. Going from two to
three copies reduced the median IOPS by 88% on Btrfs and 10% on
OpenZFS in this workload.

Li Chen (6):
  btrfs: size replacement I/O for the stripes on the source device
  btrfs: support experimental three-copy DUP on one device
  btrfs: allow three-copy DUP stripes to occupy separate free ranges
  btrfs: place inline data only on sufficiently replicated metadata
  btrfs: use the mapped profile and run length for remapped I/O
  btrfs: use the metadata allocation profile for remap tree chunks

 fs/btrfs/Kconfig                |   2 +
 fs/btrfs/bio.c                  |   2 +-
 fs/btrfs/block-group.c          | 106 ++++++++--
 fs/btrfs/block-group.h          |   3 +-
 fs/btrfs/defrag.c               |   4 +-
 fs/btrfs/disk-io.c              |   2 +-
 fs/btrfs/extent-tree.c          |  11 +-
 fs/btrfs/fs.h                   |   1 +
 fs/btrfs/inode.c                |   2 +-
 fs/btrfs/reflink.c              |   3 +-
 fs/btrfs/relocation.c           |   5 +-
 fs/btrfs/scrub.c                |   4 +-
 fs/btrfs/space-info.c           |   2 +-
 fs/btrfs/super.c                |   5 +-
 fs/btrfs/sysfs.c                |   2 +
 fs/btrfs/transaction.c          |   2 +-
 fs/btrfs/tree-checker.c         |  87 +++++++-
 fs/btrfs/tree-checker.h         |   2 +-
 fs/btrfs/volumes.c              | 359 +++++++++++++++++++++++---------
 fs/btrfs/volumes.h              |   7 +-
 fs/btrfs/zoned.c                |   2 +-
 include/uapi/linux/btrfs.h      |   1 +
 include/uapi/linux/btrfs_tree.h |  19 ++
 23 files changed, 491 insertions(+), 142 deletions(-)


base-commit: dd710377456af54e4b11a7932a8b98c673f8e8ba
