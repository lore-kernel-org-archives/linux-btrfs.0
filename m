Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796699911;
	b=x6KPJi5UdSWLFnKV0Erp+bwCB59SPQgBOcWxFkyIwkETI0VEzaeAkJRMDZdlnp9/tx9E
	 l+zEen0p66EDFwF/vW7MbH13Tr6uaQCnusEswwuL+/1bqR56dnw0wd01y14dNTgVFtoTL
	 6sKlDCL98reogpsigl7C2u+YO2VC9IZF4J4H6QTEelyiUqeYN92XhSxg1v52FyrA4znRe
	 DbLn+VzNQhCTbqBa/DSptTZu9sE9cBr2z0Y0/IyriFNMGadfmaKap91ZoNHNXx/P5oS4m
	 wyCVh38qwiiKKKWUelbHhAOT/Uu9Yxih9Iod2nCKojsQFeOFnSd9zqDScHhCbIX42Jw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796699911;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Message-ID:
	 In-Reply-To:References:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Importance:User-Agent:X-Mailer;
	bh=6T2NEI+MUu2zMiap74TOaAjSD4N9q6IJCPQxEDgGz0g=;
	b=FI0qhJ++ESGkTgo3Y0j25nIoU8TyOCWHf/+Y7S9r0XJgY61g/FnF54k/AXqt9j1GxRrc
	 fw1lXUWXC9r+ouY2GE166TrZQ/CMwXdYJvTjnhusSfJ8/b2cAy9Wgsxs+RF7fEivVs8OP
	 t2bp22rm8NTqynBs9MCnHR6jAIcRhkGfI3nOrmGh+VrUHb/ctTXKnqLQDheIGqPkLpDWy
	 SSlfq9gqncSsmdenyjOmjI+jHPejC0KdIjCMJHjLLljANa75onkPnSq1czPDH3NUYL7Ls
	 e+myUcD2G05I6xGHzWloxrlaN9jopPEVvr+rfOiKjgW68CuV5/pbunsqo63vigxr1qA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.beauty;
	spf=pass smtp.mailfrom=linux.beauty;
	dkim=pass header.d=linux.beauty header.i=@linux.beauty header.a=rsa-sha256 header.s=zmail header.b=hy3ysK8o;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.13
Received: from sender5-op-o13.zoho.com (sender5-op-o13.zoho.com [165.173.182.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74E66606A31D;
	Tue,  8 Dec 2026 03:18:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74E66606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.beauty
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.beauty
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.beauty header.i=@linux.beauty header.a=rsa-sha256 header.s=zmail header.b=hy3ysK8o
ARC-Seal: i=1; a=rsa-sha256; t=1796699905; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=AHrJPrYT2EqIbWwRLo5Ltl+K05/ZwQYWappz7pRPzmxg2J/fFDBGGjUss0g44VyeEIRt4HXwkoTKc9lXVQXCwGk5RGkQ4xjO4RBIpbw5KW5V+Zk09cg+EoWZRvxqqMRnyHdwG3pZ2JyTr/NVyxWD78OPsHXlexbJQb0yg9cmBX4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796699905; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=6T2NEI+MUu2zMiap74TOaAjSD4N9q6IJCPQxEDgGz0g=; 
	b=m10RzsYiJNE6WphkGViM2CHsIIdwECtX/ixqHEKWyyJislXE1vaYBFBu4BUmNMg2UgcWxrJR0FE2jXCSAJaAL5MOZUotLyTRB5sUeYyC6mXuciFcQk+BYu6RoEuKc5hs5oJsZo/QOE6o/MNIoFjOmR6f93Ewa320+ENupbZFnj4=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=linux.beauty;
	spf=pass  smtp.mailfrom=me@linux.beauty;
	dmarc=pass header.from=<me@linux.beauty>
DKIM-Signature: a=rsa-sha256; b=hy3ysK8oSfWKDqKxW1pzbBmjux+WsvgpvjimOx32jSkGyC/nXi7tn98uzqLPbit27mu77PUiKTQROjy/zEa7oHV670hDO6q/26z7dMaYJLqXEvgt7y6i7yX5eokk5RV167Mjnp/hz//aDnPPrpKCbf8LVP/nY2TPF0W88/cZ5PM=; c=relaxed/relaxed; s=zmail; d=linux.beauty; v=1; bh=6T2NEI+MUu2zMiap74TOaAjSD4N9q6IJCPQxEDgGz0g=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: from mail.zoho.com by mx.zohomail.com
	with SMTP id 1796699903498587.3843113161289; Mon, 7 Dec 2026 19:18:23 -0800 (PST)
Date: Tue, 08 Dec 2026 11:18:23 +0800
From: Li Chen <me@linux.beauty>
To: "Qu Wenruo" <quwenruo.btrfs@gmx.com>
Cc: "linux-btrfs" <linux-btrfs@vger.kernel.org>,
	"David Sterba" <dsterba@suse.com>, "Chris Mason" <mason@kernel.org>,
	"Anand Jain" <asj@kernel.org>, "Filipe Manana" <fdmanana@suse.com>,
	"Zorro Lang" <zlang@kernel.org>, "fstests" <fstests@vger.kernel.org>
Message-ID: <1a253a8d5f6.66c910f71342146.3579424100677445561@linux.beauty>
In-Reply-To: <2b7baed2-5545-4b10-a15a-09513002f8e6@gmx.com>
References: <linux-cover.1796633338.git.me@linux.beauty> <2b7baed2-5545-4b10-a15a-09513002f8e6@gmx.com>
Subject: Re: [RFC PATCH 0/6] btrfs: support three-copy DUP on one device
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Importance: Medium
User-Agent: Zoho Mail
X-Mailer: Zoho Mail

Hi Wenruo,

Thanks for your reply, and sorry for not giving the full context earlier

 ---- On Tue, 08 Dec 2026 04:53:11 +0800  Qu Wenruo <quwenruo.btrfs@gmx.com=
> wrote ---=20
 >=20
 >=20
 > =E5=9C=A8 2026/12/8 01:07, Li Chen =E5=86=99=E9=81=93:
 > > One intended use is spacecraft storage exposed to radiation-induced bi=
t
 > > upsets.
 >=20
 > Typical LLM overstatement.
 >=20
 > In that case, your storage controller is the weakest link. With it down,=
=20
 > no matter how many copies there are, it will be not recoverable.
=20
This use case actually comes from a real-world issue I ran into after recen=
tly joining
a low-Earth orbit satellite startup, where I've been working on locking dow=
n the linux kernel
because we're looking to run high-compute SoCs without radiation hardening =
and heavy workloads on orbit.

You're totally right that if the controller dies for good, all copies are t=
oast anyway.
For temporary connection glitches, though, we have an external MCU running =
our automated
recovery (FDIR) that can just hard-reboot the main processor.

Using DUP:3 is really meant for when the drive is still working fine, but t=
wo copies of a
sector get corrupted. In space, radiation makes bit-flips and data corrupti=
on way more
common than on Earth=E2=80=94especially as you go to higher orbits. Honestl=
y, dealing with that
kind of corruption is still one of the biggest headaches in aerospace right=
 now.

 > > A bit flip in stored data can remain latent between scrubs. With
 > > two-copy DUP, a second error in the other replica of the same sector c=
an
 > > leave both replicas failing their checksum before the first is repaire=
d.
 > >=20
 > > The dup=3D3 profile allocates a third range on the same Btrfs member. =
In a
 > > software fault-injection test,
 > > two data replicas had the same bit flipped
 > > at the same offset. The read recovered the original data from the thir=
d
 > > replica using the stored checksum, and scrub repaired both bad ranges.
 > > This requires readable checksum metadata. All three ranges share the
 > > member device and its controller.
 > >=20
 > > OpenZFS offers a similar option on a single-disk pool. Its per-dataset
 > > copies property accepts 1, 2 or 3. For example, zfs set copies=3D3 tan=
k/fs
 > > stores three copies of newly written file data on that disk. Btrfs let=
s
 > > the user choose the data and metadata profiles separately.
 >=20
 > I don't think it's really useful.
 >=20
 > DUP is already making metadata space calculation more complex, 3-way dup=
=20
 > is only to make things worse.

Totally fai. I know an edge case like this adds a lot of maintenance headac=
hes, so sorry about that!

 >=20
 > Finally, I no longer trust any new feature purposed by LLM.
 >=20
 > So NACK.
 >=20
 > >=20
 > > The kernel uses the existing DUP mapping and repair paths. A RAID
 > > attribute entry describes three stripes on one member for allocation
 > > and space accounting. A three-copy chunk sets the DUP bit along with
 > > bits 16 and 17. The dup3 incompatibility bit covers on-disk block grou=
ps
 > > and saved balance requests. Creation and recognition require experimen=
tal
 > > builds.
 > >=20
 > > The six patches cover device replacement, the format, allocation in
 > > fragmented space, inline file placement, mirror lookup after remap and
 > > the metadata profile used to allocate and relocate the remap tree.
 > > The btrfs-progs companion implements mkfs, balance and offline tools.
 > > The fstests companion exercises scrub with two damaged stripes and
 > > space accounting while DUP:3 and RAID1C4 groups coexist.
 > >=20
 > > I'm posting the kernel patches first for feedback on the DUP:3 profile
 > > and its on-disk encoding. The btrfs-progs and fstests series are ready=
.
 > > I'll post both if there's interest in the proposal or if anyone would
 > > like to try dup=3D3.
 > >=20
 > > I compared this series with OpenZFS 2.4.99 (0d51cb602628) on the same
 > > 4 GiB partition of an NVMe-backed virtio disk in a four-vCPU KVM guest=
.
 > > Btrfs used 16 KiB nodes and the same profile for data and metadata.
 > > On these small filesystems mkfs.btrfs initially allocated 256 MiB of
 > > metadata for DUP and 32 MiB for DUP:3. OpenZFS used one vdev with
 > > ashift=3D12, compression off and recordsize set to the request size.
 > >=20
 > > The table gives medians of four fresh formats per configuration, with
 > > the run order rotated. fio 3.41 overwrote and read back 128 MiB files
 > > using one direct I/O job, io_uring with force_async=3D1 and queue dept=
h
 > > 16. Each job ran for five seconds after a one-second warmup.
 > >=20
 > >                                Two copies       Three copies
 > > Workload                      Btrfs  OpenZFS    Btrfs  OpenZFS
 > > 128 KiB seq read (MiB/s)      3,047    2,430    2,613    2,641
 > > 128 KiB seq write (MiB/s)       862      802      506      685
 > > 4 KiB rand read (IOPS)       40,124   28,343   42,831   28,725
 > > 4 KiB rand write (IOPS)      17,378   14,781    2,093   13,330
 > > 4 KiB sync write (ops/s)        149      286      141      271
 > > 4 KiB sync write p99 (ms)      13.8      7.3     13.4      6.8
 > >=20
 > > The sync test issued 192 buffered 4 KiB overwrites, each followed by
 > > fdatasync. The rate includes a final filesystem or pool sync. The p99
 > > is the latency of one overwrite and its fdatasync. On this single-vdev
 > > pool, OpenZFS uses one copy for its intent-log blocks.
 > >=20
 > > The largest difference was in 4 KiB random writes. Going from two to
 > > three copies reduced the median IOPS by 88% on Btrfs and 10% on
 > > OpenZFS in this workload.
 > >=20
 > > Li Chen (6):
 > >    btrfs: size replacement I/O for the stripes on the source device
 > >    btrfs: support experimental three-copy DUP on one device
 > >    btrfs: allow three-copy DUP stripes to occupy separate free ranges
 > >    btrfs: place inline data only on sufficiently replicated metadata
 > >    btrfs: use the mapped profile and run length for remapped I/O
 > >    btrfs: use the metadata allocation profile for remap tree chunks
 > >=20
 > >   fs/btrfs/Kconfig                |   2 +
 > >   fs/btrfs/bio.c                  |   2 +-
 > >   fs/btrfs/block-group.c          | 106 ++++++++--
 > >   fs/btrfs/block-group.h          |   3 +-
 > >   fs/btrfs/defrag.c               |   4 +-
 > >   fs/btrfs/disk-io.c              |   2 +-
 > >   fs/btrfs/extent-tree.c          |  11 +-
 > >   fs/btrfs/fs.h                   |   1 +
 > >   fs/btrfs/inode.c                |   2 +-
 > >   fs/btrfs/reflink.c              |   3 +-
 > >   fs/btrfs/relocation.c           |   5 +-
 > >   fs/btrfs/scrub.c                |   4 +-
 > >   fs/btrfs/space-info.c           |   2 +-
 > >   fs/btrfs/super.c                |   5 +-
 > >   fs/btrfs/sysfs.c                |   2 +
 > >   fs/btrfs/transaction.c          |   2 +-
 > >   fs/btrfs/tree-checker.c         |  87 +++++++-
 > >   fs/btrfs/tree-checker.h         |   2 +-
 > >   fs/btrfs/volumes.c              | 359 +++++++++++++++++++++++-------=
--
 > >   fs/btrfs/volumes.h              |   7 +-
 > >   fs/btrfs/zoned.c                |   2 +-
 > >   include/uapi/linux/btrfs.h      |   1 +
 > >   include/uapi/linux/btrfs_tree.h |  19 ++
 > >   23 files changed, 491 insertions(+), 142 deletions(-)
 > >=20
 > >=20
 > > base-commit: dd710377456af54e4b11a7932a8b98c673f8e8ba
 >=20
 >=20

Regards,
Li=E2=80=8B


