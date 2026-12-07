Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796676803;
	b=D42NosgWT7fNPzuNauejkff7pOAyBrjKbU1LDJJ+LTLPHUE70XNKpdC7eXbUbrXkr1Zd
	 nB7kpTS2BkUUXJ/JCa4NRUm4EEbl2UTjZq72AJnYhWyjKBg/jEC5bkh65tABZja3nadzr
	 14QLfNFcuax097KEAnf8dRqYdXXS7w2HArmXWuCSqZJzv49p/O6240ckFlX9rQjZWa/OT
	 ADkFdTo8TkPLGO0rFIl9dARbEmuPiZ1cYanelvouyTIh8bQUY90XqpW4Lkw3gaX8/sjEH
	 QT70gNh9OFGqay6kRj8YQdp6pJO9YdZAwo8igZFpwG/CTLcNFskgSo87zVoJ+oBGNOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796676803;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=Yja4INghDuenIOluilkLzyDy9Ic4VFVxrR1h7noRZgk=;
	b=1r/D++E1GT77ZLvEMRlbYFw5i5C0orDGMha8lGgxiU5/YbJLrDmI5c67GW206/CUBw6Z
	 cmamw1A2JmDiHoZieZPjFAH44ytA8cxE1Js0rMFbrbxjP0nFfJEXViexmdXm6vsha0i1V
	 CUbKYpjOpoPM9i8JMpBGyDK8HvJ2S/vOVWcDeUOXIC7pDxpXWoO4NwTZJTHsqLhCgNQKZ
	 9abND8qWRhh3sphV0asaLzgJ5WCtJulJZBnZqja2FgiiKSEBqnL4ZG99fcuVJfyAElUN/
	 3fS3GUQC60czzhsX+9Fmtlfe4kJ7s+HHodlZP6JNxNeVoD4aXN4xvSO3cOTg5W6BVhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.com;
	spf=pass smtp.mailfrom=gmx.com;
	dkim=pass header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=P7cROTvD;
	arc=none smtp.remote-ip=212.227.17.20
Received: from mout.gmx.net (mout.gmx.net [212.227.17.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B635A606A31C
	for <linux-btrfs@vger.kernel.org>; Mon,  7 Dec 2026 20:53:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B635A606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=P7cROTvD
DKIM2-Signature:  i=1; m=1; t=1796676800;
 mf=PHF1d2VucnVvLmJ0cmZzQGdteC5jb20+;
 rt=PGxpbnV4LWJ0cmZzQHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.com;
 s=s31663417:rsa-sha256:hkkLnYv1mH5vIdd/SEMiYdW7rvmU
   skc6Alpd4oEapIWa7iXRcxjldz7hAIlrsR5oDj3xaQnbFLlWsCTnI4sgmH3rH45mhxPkVuZD094
   k0rhOPfoaRbWFzuryJCQw/57Sl7SsnYZEFtjEdtbVceWQKn4AwlfjARKv1BkCygJbFyY9ByZkzN
   YVAYNad+++eyf47tezOsEZ+bYdznraTtrKIJcKZ+a58ZWkpkytfvFiANnYTjb5v56tYdxNyzpY2
   Xb+eH46wND+0CY5flrTPk7Kcjij7P+fY1nPFhOfTivPEj01jNPYlF6mc/TTWiQsAinS8mNOc9H7
   zJdcR1ZAgQ2MyQ==;
Message-Instance:  m=1;
 h=sha256:
   8+aYB2cHJIGxW/NeUh3dyUvl0b3KTW0lG212d0HUDoA=:
   +WTLRixeNcNRSLzNgOCKPBWCEol4fqhf19215fPw/g8=,
  sha512:
   ev6Yge6IPogH1gaSgpu+ab8JyL2pcj8TtQOxD60viSRsSXa4YS9mqDsp8bZydWrwl4Q4hUksHHfF3z8oNRCQKQ==:
   Aeo7FaXNm1/r+StoClpXEXMX5i8mzH/rUeovNrRC1DSdQKEA1YaRBkSPncA8f/cHf6l9ck3rRVWscXfKODu2Gw==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.com;
	s=s31663417; t=1796676797; x=1797281597; i=quwenruo.btrfs@gmx.com;
	bh=Yja4INghDuenIOluilkLzyDy9Ic4VFVxrR1h7noRZgk=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=P7cROTvDB8f4hJYJPR6EuL/thBwoNaubgzZQIqD0Qqguvpg2XFMMcPbdnEt4B7Bk
	 MWMVi8DW9u1XHshl+ToafkqBMRleAzmoQNCTpr+q/GZ4AxHCi1DHOdDPF8ugv9JJO
	 XN2owZyYvSn2aJUuaKtRTmIjZYUQv0MIT3G6loLxlmfKPDfefLmTL1qG3tN45eByv
	 MXhyAtMWFf5/59vWbwaraC+qF8HrrxfX8+WICOrjnpJ0QN7LVqbwkzeZo7HfTBy+l
	 yLulc+dBwl5Cxcb2KbZKYblrEjsKvAKRE6x4hNwQD0cDyeTkQtqy391HBhSfViiuD
	 KB5hDx5R5Np5Lp5V1g==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.174]) with ESMTPSA (Nemesis) id 1N1wpt-1ycQQn1zSr-016hA7; Mon, 07
 Dec 2026 21:53:17 +0100
Message-ID: <2b7baed2-5545-4b10-a15a-09513002f8e6@gmx.com>
Date: Tue, 8 Dec 2026 07:23:11 +1030
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH 0/6] btrfs: support three-copy DUP on one device
To: Li Chen <me@linux.beauty>, linux-btrfs@vger.kernel.org
Cc: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>,
 Anand Jain <asj@kernel.org>, Filipe Manana <fdmanana@suse.com>,
 Zorro Lang <zlang@kernel.org>, fstests@vger.kernel.org
References: <linux-cover.1796633338.git.me@linux.beauty>
Content-Language: en-US
From: Qu Wenruo <quwenruo.btrfs@gmx.com>
Autocrypt: addr=quwenruo.btrfs@gmx.com; keydata=
 xsBNBFnVga8BCACyhFP3ExcTIuB73jDIBA/vSoYcTyysFQzPvez64TUSCv1SgXEByR7fju3o
 8RfaWuHCnkkea5luuTZMqfgTXrun2dqNVYDNOV6RIVrc4YuG20yhC1epnV55fJCThqij0MRL
 1NxPKXIlEdHvN0Kov3CtWA+R1iNN0RCeVun7rmOrrjBK573aWC5sgP7YsBOLK79H3tmUtz6b
 9Imuj0ZyEsa76Xg9PX9Hn2myKj1hfWGS+5og9Va4hrwQC8ipjXik6NKR5GDV+hOZkktU81G5
 gkQtGB9jOAYRs86QG/b7PtIlbd3+pppT0gaS+wvwMs8cuNG+Pu6KO1oC4jgdseFLu7NpABEB
 AAHNIlF1IFdlbnJ1byA8cXV3ZW5ydW8uYnRyZnNAZ214LmNvbT7CwJQEEwEIAD4CGwMFCwkI
 BwIGFQgJCgsCBBYCAwECHgECF4AWIQQt33LlpaVbqJ2qQuHCPZHzoSX+qAUCat7o8gUJFKS8
 OQAKCRDCPZHzoSX+qAogB/9C5ErH7KGAGpcLPte3Wcfdt3acCkGAuMpCjqOt8BVw30mX0kmF
 SRo2nODjz8YsYhWR1T8L3ylANAS/IGIJ64idBmObaqGHQn845nXLIvG33LqMsAGXmOJdRgTT
 BnBA+QFCEIZpo7L9Qt1dOQdHSpHT31Ta1kKsbDm582KPVBl6KRcJJBnjudIerOA1/L/zEyDa
 YjIfHIcvuM3Xm8AS00iBpsmc151QgCPljqnSRXBiup9C1oMgVlaROhY1iDam4UIQB6glkHQs
 LZhUmFDNimX5LxfOzi2pFJSjJvPclRZVX7Sq6XhK/OFb6IvswN7i0nUYZMQfuGDNqGn70ic3
 AQImzsBNBFnVga8BCACqU+th4Esy/c8BnvliFAjAfpzhI1wH76FD1MJPmAhA3DnX5JDORcga
 CbPEwhLj1xlwTgpeT+QfDmGJ5B5BlrrQFZVE1fChEjiJvyiSAO4yQPkrPVYTI7Xj34FnscPj
 /IrRUUka68MlHxPtFnAHr25VIuOS41lmYKYNwPNLRz9Ik6DmeTG3WJO2BQRNvXA0pXrJH1fN
 GSsRb+pKEKHKtL1803x71zQxCwLh+zLP1iXHVM5j8gX9zqupigQR/Cel2XPS44zWcDW8r7B0
 q1eW4Jrv0x19p4P923voqn+joIAostyNTUjCeSrUdKth9jcdlam9X2DziA/DHDFfS5eq4fEv
 ABEBAAHCwHwEGAEIACYCGwwWIQQt33LlpaVbqJ2qQuHCPZHzoSX+qAUCat7pCgUJFMw7KQAK
 CRDCPZHzoSX+qEjbB/9crFFjips2NKxkt2XUutUIKjBoUlg/xCeFIj8PsTuJePhrV9HzgKsa
 rJgSqo3t78oQWmeaP9WPoDYjfhOkQXEs+G9UwHe/LENm70+Q1jrwY3nlcR3YrkDCJ+EvMZOW
 ackgcOYn46Iri9DN91FbSTszPMnwHi/nf0aeJXicO9krrY5C8mUxv4CSKeKSRg/5BR59uDiy
 9CMRHDtIDnpDWaLOXtUeowCdiC5O/jA571PMFx3Aolc7g4SSyNbYodblCBOdJrh0CVm2LlQW
 3SXrvFpSAw7LMVDgsS8pTRt4A11eTIS7mz0zqafTohXP1wt+575IBHK5ZpThQb+PzSQmxAqa
In-Reply-To: <linux-cover.1796633338.git.me@linux.beauty>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:TGb6x+2IqU29tQLzvU6cixzVGmW5QD1ASFOJbMEEtJBYo4fJuZx
 o1EIikWd4bBLZSTId6vEkLZlpqtJvhQJyANLvaknBpN1g1gngEN0bdu4tfeKu9H6ECULCUQ
 yemetcU18/Iv2c2/gRWGc+lUm1cbGG76Mn4qu1BJxYkyrzlZ7vBbYjWW06z0jXSpz9HUbXB
 8poxtsCHcdZ1TvRjRwpsQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:7pztGbg0OL4=;VJewqdteAoG/mrN8L7sucfl3ORd
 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



=E5=9C=A8 2026/12/8 01:07, Li Chen =E5=86=99=E9=81=93:
> One intended use is spacecraft storage exposed to radiation-induced bit
> upsets.

Typical LLM overstatement.

In that case, your storage controller is the weakest link. With it down,=
=20
no matter how many copies there are, it will be not recoverable.

> A bit flip in stored data can remain latent between scrubs. With
> two-copy DUP, a second error in the other replica of the same sector can
> leave both replicas failing their checksum before the first is repaired.
>=20
> The dup=3D3 profile allocates a third range on the same Btrfs member. In=
 a
> software fault-injection test,
> two data replicas had the same bit flipped
> at the same offset. The read recovered the original data from the third
> replica using the stored checksum, and scrub repaired both bad ranges.
> This requires readable checksum metadata. All three ranges share the
> member device and its controller.
>=20
> OpenZFS offers a similar option on a single-disk pool. Its per-dataset
> copies property accepts 1, 2 or 3. For example, zfs set copies=3D3 tank/=
fs
> stores three copies of newly written file data on that disk. Btrfs lets
> the user choose the data and metadata profiles separately.

I don't think it's really useful.

DUP is already making metadata space calculation more complex, 3-way dup=
=20
is only to make things worse.


Finally, I no longer trust any new feature purposed by LLM.

So NACK.

>=20
> The kernel uses the existing DUP mapping and repair paths. A RAID
> attribute entry describes three stripes on one member for allocation
> and space accounting. A three-copy chunk sets the DUP bit along with
> bits 16 and 17. The dup3 incompatibility bit covers on-disk block groups
> and saved balance requests. Creation and recognition require experimenta=
l
> builds.
>=20
> The six patches cover device replacement, the format, allocation in
> fragmented space, inline file placement, mirror lookup after remap and
> the metadata profile used to allocate and relocate the remap tree.
> The btrfs-progs companion implements mkfs, balance and offline tools.
> The fstests companion exercises scrub with two damaged stripes and
> space accounting while DUP:3 and RAID1C4 groups coexist.
>=20
> I'm posting the kernel patches first for feedback on the DUP:3 profile
> and its on-disk encoding. The btrfs-progs and fstests series are ready.
> I'll post both if there's interest in the proposal or if anyone would
> like to try dup=3D3.
>=20
> I compared this series with OpenZFS 2.4.99 (0d51cb602628) on the same
> 4 GiB partition of an NVMe-backed virtio disk in a four-vCPU KVM guest.
> Btrfs used 16 KiB nodes and the same profile for data and metadata.
> On these small filesystems mkfs.btrfs initially allocated 256 MiB of
> metadata for DUP and 32 MiB for DUP:3. OpenZFS used one vdev with
> ashift=3D12, compression off and recordsize set to the request size.
>=20
> The table gives medians of four fresh formats per configuration, with
> the run order rotated. fio 3.41 overwrote and read back 128 MiB files
> using one direct I/O job, io_uring with force_async=3D1 and queue depth
> 16. Each job ran for five seconds after a one-second warmup.
>=20
>                                Two copies       Three copies
> Workload                      Btrfs  OpenZFS    Btrfs  OpenZFS
> 128 KiB seq read (MiB/s)      3,047    2,430    2,613    2,641
> 128 KiB seq write (MiB/s)       862      802      506      685
> 4 KiB rand read (IOPS)       40,124   28,343   42,831   28,725
> 4 KiB rand write (IOPS)      17,378   14,781    2,093   13,330
> 4 KiB sync write (ops/s)        149      286      141      271
> 4 KiB sync write p99 (ms)      13.8      7.3     13.4      6.8
>=20
> The sync test issued 192 buffered 4 KiB overwrites, each followed by
> fdatasync. The rate includes a final filesystem or pool sync. The p99
> is the latency of one overwrite and its fdatasync. On this single-vdev
> pool, OpenZFS uses one copy for its intent-log blocks.
>=20
> The largest difference was in 4 KiB random writes. Going from two to
> three copies reduced the median IOPS by 88% on Btrfs and 10% on
> OpenZFS in this workload.
>=20
> Li Chen (6):
>    btrfs: size replacement I/O for the stripes on the source device
>    btrfs: support experimental three-copy DUP on one device
>    btrfs: allow three-copy DUP stripes to occupy separate free ranges
>    btrfs: place inline data only on sufficiently replicated metadata
>    btrfs: use the mapped profile and run length for remapped I/O
>    btrfs: use the metadata allocation profile for remap tree chunks
>=20
>   fs/btrfs/Kconfig                |   2 +
>   fs/btrfs/bio.c                  |   2 +-
>   fs/btrfs/block-group.c          | 106 ++++++++--
>   fs/btrfs/block-group.h          |   3 +-
>   fs/btrfs/defrag.c               |   4 +-
>   fs/btrfs/disk-io.c              |   2 +-
>   fs/btrfs/extent-tree.c          |  11 +-
>   fs/btrfs/fs.h                   |   1 +
>   fs/btrfs/inode.c                |   2 +-
>   fs/btrfs/reflink.c              |   3 +-
>   fs/btrfs/relocation.c           |   5 +-
>   fs/btrfs/scrub.c                |   4 +-
>   fs/btrfs/space-info.c           |   2 +-
>   fs/btrfs/super.c                |   5 +-
>   fs/btrfs/sysfs.c                |   2 +
>   fs/btrfs/transaction.c          |   2 +-
>   fs/btrfs/tree-checker.c         |  87 +++++++-
>   fs/btrfs/tree-checker.h         |   2 +-
>   fs/btrfs/volumes.c              | 359 +++++++++++++++++++++++---------
>   fs/btrfs/volumes.h              |   7 +-
>   fs/btrfs/zoned.c                |   2 +-
>   include/uapi/linux/btrfs.h      |   1 +
>   include/uapi/linux/btrfs_tree.h |  19 ++
>   23 files changed, 491 insertions(+), 142 deletions(-)
>=20
>=20
> base-commit: dd710377456af54e4b11a7932a8b98c673f8e8ba

