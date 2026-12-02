Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796184175;
	b=CMNoXAjWLeaEMvpq3HGx7p0FeZPdfjawCFPf5I6hL6rTvAfrosZPhhXXstGD5DMDtfcA
	 tiVUFLqm267tdIkn+nMQSTTbqN5RV+TtNBY2KBLtR4eZlvFCLXL1sjKJVS4mCfc5K12U2
	 644FlKdCVshGNto2bLFKuTfoqWippEVuRfp9yIc51UFjcs6a2YnWhz3NockM1hXg0qYvL
	 rc0dGa5JzrtZP14rUGFGuNiwWz8gcyFqbaaa9xeby7gJwJpNcPZAOzEslbLskNQDl4Y/W
	 duTn3cW+6+iuPTBrh3oKeYA21P3+qf8UH1oZ0cBoVLnM2LYT+h/VZYjJsNdxr5ZG5uQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796184175;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=OQA0HyNCajVgWuhqwtoDvIduWJmtoEeLhZ8C1COoiZk=;
	b=elubldRcfhCjDIFHjmTJGlNKzH5yXqjje0sUCsqzzJsLbSlDOiXSTiSv3L+g4ej+UTy/
	 8dN4dvihHaZEofKhdId9V6gqyjwjXZt3tFBqNlm1oE21esfAunJxg93+Rk/LDEQSFZPM5
	 0A1B58BjwvOquM4oU+sWSGiLgUMx22gY9mFsHBjskKkWlldUUYEuebFCKqS8HKukh59KB
	 SeXchNvLD5+sRFPNIblmn1pAIh6jpOjQenYgOSIdmigXzQyCgYy250WYt/2xCvf0VcJCU
	 lpKDO0mEA721/tAONI7zebFcQspizh2m7IILr7R9lL4ZCfkd99NrUSph8oDcsMzq0mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.com;
	spf=pass smtp.mailfrom=gmx.com;
	dkim=pass header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=l0mKat0Q;
	arc=none smtp.remote-ip=212.227.17.20
Received: from mout.gmx.net (mout.gmx.net [212.227.17.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0654B606A322
	for <linux-btrfs@vger.kernel.org>; Wed,  2 Dec 2026 04:02:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0654B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=l0mKat0Q
DKIM2-Signature:  i=1; m=1; t=1796184172;
 mf=PHF1d2VucnVvLmJ0cmZzQGdteC5jb20+;
 rt=PGxpbnV4LWJ0cmZzQHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.com;
 s=s31663417:rsa-sha256:bQ/FfmROjTHZAbSOeoFDh6IAJtOo
   liHXb9rgdP8FedUdA/9MR5eGicD7L//DbRBOCT7v0tvYXgo5XG1y9G/hsmiVw1KFfqskLc2WFNp
   HtV66URzR9xb9LaVgVQC+cTf9YcsNYvdyBSt+2tQq4Bz+LU6tFNjEHUHCOGvMdbQ7fewi09C/jT
   QfhAV/XiVAdQbfnq3qLoCdw7jvx0AMX2HHqzPEnoIpeVwC0DvQq/YTqXG270tgmvGNNBfbOjE0A
   FXnsXR/bzRL//bhErNP0sfb1bfQo7HW4dxNhtNXdyafr7ir345ejhC/TrkPFYTc/rBHIBJ7Tnh3
   f1V/K1mEknhIUg==;
Message-Instance:  m=1;
 h=sha256:
   sRQlwzOqvpRZWi+7XM9QUx3ypN9S8Klw84ibdsqAhhU=:
   sr2WG6R1KhHf/LfZbybFZMu7kfNd/Ac5BHav9eoU8b0=,
  sha512:
   5AIuqr5CZf2VlNQ5KMPCRu8ALWAelAAIUmclm7ZNN0vn3Ku0Y2nkQ4LyEzxWveJzqMUURIf/IrJrMK8Wwdtz4Q==:
   AJmtJPvyIq4njp2Kvm2tiHbtMQBPtjSY7jJFE7A/R57TpoQfoF+BxDwCldZ3gFVCpti6K4UzvzG7XYl/GAapDw==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.com;
	s=s31663417; t=1796184166; x=1796788966; i=quwenruo.btrfs@gmx.com;
	bh=OQA0HyNCajVgWuhqwtoDvIduWJmtoEeLhZ8C1COoiZk=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=l0mKat0QjfE6ALwNjgmSYBc9J+N61C3NMdMoLLSB+ITkNbiJU73axzdfyJ2+yWSs
	 we3yV50+J3punA38hqAoY/CUOhQQqYCaIEt4ovenht6wcg7uxkBeFCMNCaQQZFQTv
	 qCx4ZdGIn4IeSuXjW+GC9bZuVlVNe+jDBGS88GqUAb/8FTxdIhvIhGdWPp41H0Hln
	 3dB6MfCe3ScazszWfe3qWh7dxgDO8E1jTdNCb8/7rrqB7M27xJ0bej2zK/myrK/Lb
	 ogjDu4QFP2uxUydLeXFQ3WEB891AeeIr1Fa8YGoHGobzSKxiTSBoR/2BPYv31pYLb
	 zpeGEFYkSELcGH3Mww==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx105
 [212.227.17.174]) with ESMTPSA (Nemesis) id 1MwwZX-1yQgYA1Uct-016DCy; Wed, 02
 Dec 2026 05:02:46 +0100
Message-ID: <1cdc07ee-b7c4-444e-a19b-a90c9349a3b5@gmx.com>
Date: Wed, 2 Dec 2026 14:32:39 +1030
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
Subject: Re: [PATCH 1/2] btrfs: fix lost inode flag updates between writeback
 and fileattr_set
To: karthickkumaran.asv@gmail.com, David Sterba <dsterba@suse.com>,
 Chris Mason <mason@kernel.org>, Nick Terrell <terrelln@fb.com>,
 Anand Jain <anand.jain@oracle.com>, Boris Burkov <boris@bur.io>,
 Leo Martins <loemra.dev@gmail.com>
Cc: linux-btrfs@vger.kernel.org
References: <20261201-btrfs-inode-flags-race-v1-0-94aebc02daa1@gmail.com>
 <20261201-btrfs-inode-flags-race-v1-1-94aebc02daa1@gmail.com>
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
In-Reply-To: <20261201-btrfs-inode-flags-race-v1-1-94aebc02daa1@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:9zFPw4OnSwG75Y22kTyzQ0jIqpONSmwWUr+zDIBF+a18Qksxx7O
 34M2X7anRywm797GJQ6U9fsXSN5dM5NDbPHrT3ZSVnq0D8AUlHdHXX4epYvaSue5YCYrw3o
 telXDbmw/bj3wlVpPhczODYtcUi7RtGGwqhNY12xq7kdyTihHOe5F1/QmhHgIXEfnkYtOd3
 XrjPykk9Ct9V0XQ2Me0HQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:cG/paIA+6ME=;4Qn6AFdRcZoM2MOCXniwkJ1hY+H
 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



=E5=9C=A8 2026/12/2 11:04, Karthick Kumaran via B4 Relay =E5=86=99=E9=81=
=93:
> From: Karthick Kumaran <karthickkumaran.asv@gmail.com>
>=20
> compress_file_range() sets BTRFS_INODE_NOCOMPRESS on inode->flags with a
> plain read-modify-write when it finds data incompressible.  It runs from
> a writeback worker and does not hold the VFS inode lock.
>=20
> btrfs_fileattr_set() (FS_IOC_SETFLAGS / FS_IOC_FSSETXATTR) holds the
> inode lock, but it samples inode->flags into a local copy, starts a
> transaction and possibly updates the compression property, and then
> writes the whole local copy back:
>=20
>    CPU 0 (ioctl)                  CPU 1 (writeback worker)
>    btrfs_fileattr_set()
>      flags =3D inode->flags;
>      btrfs_start_transaction()
>                                   compress_file_range()
>                                     inode->flags |=3D NOCOMPRESS;

If you concern is purely about the RMW being non-atomic, why not change=20
it to set/clear_bit() instead. And use WRITE_ONCE() for the only call=20
site that completely assign the value?

Doing everything under spinlock seems overkilled.

>      inode->flags =3D flags;        <- NOCOMPRESS is lost
>=20
> If the ioctl stores last, the NOCOMPRESS hint is lost and every later
> writeback wastes CPU recompressing data we already know is
> incompressible.  If the worker's store lands last, it can write back a
> stale value and silently undo the user's chattr change.
>=20
> Fix this by doing all runtime read-modify-write updates of inode->flags
> under inode->lock via a new helper, btrfs_inode_change_flags(), and by
> making btrfs_fileattr_set() apply only the bits it actually changed
> relative to the value it sampled, rather than overwriting the whole
> word. The store is done with WRITE_ONCE() since bit tests of
> inode->flags remain lockless. inode->lock is a spinlock that the
> writeback worker can safely take; taking the VFS inode lock there would
> deadlock against callers that wait for writeback while holding it (e.g.
> fsync).
>=20
> The race can be reproduced by toggling an unrelated attribute with
> FS_IOC_FSSETXATTR while writing back incompressible data on a
> compress=3Dzstd mount: the file ends up without NOCOMPRESS (no 'm' in
> lsattr). KCSAN also reports it as a data race between
> compress_file_range() and btrfs_fileattr_set().
>=20
> Fixes: d2b8fcfe4315 ("btrfs: modify local copy of btrfs_inode flags")
> Link: https://sashiko.dev/#/bug/linux-249f973b-6e85-4fe0-80d5-5b42e7be3e=
22
> Signed-off-by: Karthick Kumaran <karthickkumaran.asv@gmail.com>
> ---
>   fs/btrfs/btrfs_inode.h | 27 ++++++++++++++++++++++++++-
>   fs/btrfs/inode.c       |  2 +-
>   fs/btrfs/ioctl.c       | 15 +++++++++++++--
>   3 files changed, 40 insertions(+), 4 deletions(-)
>=20
> diff --git a/fs/btrfs/btrfs_inode.h b/fs/btrfs/btrfs_inode.h
> index c9893a1e433b..7696ff41f915 100644
> --- a/fs/btrfs/btrfs_inode.h
> +++ b/fs/btrfs/btrfs_inode.h
> @@ -323,7 +323,12 @@ struct btrfs_inode {
>   		u64 ref_root_id;
>   	};
>  =20
> -	/* Backwards incompatible flags, lower half of inode_item::flags  */
> +	/*
> +	 * Backwards incompatible flags, lower half of inode_item::flags.
> +	 *
> +	 * Once the inode is visible, read-modify-write updates must go throug=
h
> +	 * btrfs_inode_change_flags()
> +	 */
>   	u32 flags;
>   	/* Read-only compatibility flags, upper half of inode_item::flags */
>   	u32 ro_flags;
> @@ -389,6 +394,26 @@ static inline void btrfs_get_inode_key(const struct=
 btrfs_inode *inode,
>   	key->offset =3D 0;
>   }
>  =20
> +/*
> + * Set and clear bits in inode->flags as one atomic update.
> + *
> + * inode->flags is modified at runtime from contexts that do not share =
a common
> + * lock: ioctls and property handlers run with the VFS inode lock held,=
 while
> + * compress_file_range() sets BTRFS_INODE_NOCOMPRESS from a writeback w=
orker
> + * that cannot take it.  Doing the read-modify-write under inode->lock =
makes
> + * sure that an update from one context never overwrites a concurrent u=
pdate
> + * from another.  Readers that only test a bit may keep reading inode->=
flags
> + * locklessly.
> + */
> +static inline void btrfs_inode_change_flags(struct btrfs_inode *inode,
> +					    u32 set, u32 clear)
> +{
> +	spin_lock(&inode->lock);
> +	/* Pairs with lockless readers of inode->flags. */
> +	WRITE_ONCE(inode->flags, (inode->flags & ~clear) | set);
> +	spin_unlock(&inode->lock);
> +}
> +
>   static inline void btrfs_set_inode_number(struct btrfs_inode *inode, u=
64 ino)
>   {
>   	inode->vfs_inode.i_ino =3D ino;
> diff --git a/fs/btrfs/inode.c b/fs/btrfs/inode.c
> index 402bbba0b11a..7ea5e4063cb7 100644
> --- a/fs/btrfs/inode.c
> +++ b/fs/btrfs/inode.c
> @@ -977,7 +977,7 @@ static void compress_file_range(struct btrfs_work *w=
ork)
>  =20
>   mark_incompressible:
>   	if (!btrfs_test_opt(fs_info, FORCE_COMPRESS) && !inode->prop_compress=
)
> -		inode->flags |=3D BTRFS_INODE_NOCOMPRESS;
> +		btrfs_inode_change_flags(inode, BTRFS_INODE_NOCOMPRESS, 0);
>   cleanup_and_bail_uncompressed:
>   	ret =3D add_async_extent(async_chunk, start, end - start + 1, NULL);
>   	BUG_ON(ret);
> diff --git a/fs/btrfs/ioctl.c b/fs/btrfs/ioctl.c
> index 6ebb59d06b0c..5dd981e5dd1b 100644
> --- a/fs/btrfs/ioctl.c
> +++ b/fs/btrfs/ioctl.c
> @@ -288,7 +288,9 @@ int btrfs_fileattr_set(const struct mnt_idmap *idmap=
,
>   	unsigned int fsflags, old_fsflags;
>   	int ret;
>   	const char *comp =3D NULL;
> +	u32 old_flags;
>   	u32 inode_flags;
> +	u32 changed;
>   	bool prop_set =3D false;
>  =20
>   	if (btrfs_root_readonly(root))
> @@ -322,7 +324,8 @@ int btrfs_fileattr_set(const struct mnt_idmap *idmap=
,
>   	if (ret)
>   		goto out;
>  =20
> -	inode_flags =3D inode->flags;
> +	old_flags =3D READ_ONCE(inode->flags);
> +	inode_flags =3D old_flags;
>   	if (fsflags & FS_SYNC_FL)
>   		inode_flags |=3D BTRFS_INODE_SYNC;
>   	else
> @@ -472,7 +475,15 @@ int btrfs_fileattr_set(const struct mnt_idmap *idma=
p,
>   	}
>  =20
>   update_flags:
> -	inode->flags =3D inode_flags;
> +	/*
> +	 * Only apply the bits we changed relative to old_flags.  inode->flags
> +	 * may have been modified since we sampled it, e.g. by
> +	 * compress_file_range() setting BTRFS_INODE_NOCOMPRESS from writeback=
,
> +	 * and writing back our whole local copy would silently undo that.
> +	 */
> +	changed =3D inode_flags ^ old_flags;
> +	btrfs_inode_change_flags(inode, inode_flags & changed,
> +				 ~inode_flags & changed);
>   	btrfs_update_inode_mapping_flags(inode);
>   	btrfs_sync_inode_flags_to_i_flags(inode);
>   	inode_inc_iversion(&inode->vfs_inode);
>=20

