Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798321094;
	b=5ZsSK3POg0cqssn49o/7DQ3RTKsaqDDRhlTyZYEqi9ujA54KEg3mgoY82XtKeS/+oWmx
	 DYdhp5tbb6wgw1YUSt0J5rM7Yhr8izroAD9IGMOFLf+JAg4qigluXBk9JYFlOtVaSz8d4
	 CwjTNp8/OWHoOpbO40Yu85KBCTQc01w7zVbuw+UIG4ES0y0A8yMNZlgL2GRIgrZGjSi6r
	 ykmecQG0V2BVNd4fQpOh9d2TRrhGuOrPd91nNL5SqLOa1yIbqSM9JVggwwGjst2AGWDkK
	 D6ib1oiv+Cwr7S31Gd+9vzivXzthyOw9iqm776ED4IRfJXjDzLG2Merf7AoBqF/wcOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798321094;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=a5xKP6YH+GCsi9ICVzPNqpiwXP47Jv5oncnGY+Byc/s=;
	b=UpqKXc24iKnFsgvs9gGxVXeXsVXMTY55OZMHc/Z3YjnS8Y1yKsf9zz6JW0b2+qlVWKYr
	 DKQl2IC6Lt68maEsBdL4p71rnahUpBCoDQrtZg1fEY7ymmaIcUO5ZKbU4rKzs5VFEruZk
	 9LsAdwT2rit7lZjJP7kTPag/FZri+Kgt4mrdDzFJjeMXedLi61A4MMV+I3F8ocmnen50h
	 dF3PXZQeDx6vPgLZBYXUCF+8FekryhivInDLvEILtKMjdTQk/PAWgHMbJ24b0hhvwSdRZ
	 hZMXgqmaifJdfvAVH8txGE6SZTRIkWzYC80qOgvcQkRZ9HxP7kkhyfIHgXWO0NtBQ+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.com;
	spf=pass smtp.mailfrom=gmx.com;
	dkim=pass header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=VY2mbMOn;
	arc=none smtp.remote-ip=212.227.15.19
Received: from mout.gmx.net (mout.gmx.net [212.227.15.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3369606A31A
	for <linux-btrfs@vger.kernel.org>; Sat, 26 Dec 2026 21:38:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3369606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=VY2mbMOn
DKIM2-Signature:  i=1; m=1; t=1798321090;
 mf=PHF1d2VucnVvLmJ0cmZzQGdteC5jb20+;
 rt=PGxpbnV4LWJ0cmZzQHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.com;
 s=s31663417:rsa-sha256:d9QdwjKBfhaDIeSXCl1xqP8iGOnX
   B5/Mf6+YEPuOwzzr8nDLXyrsMLyvxx7x8ZCOPx27q64sSjLQsW7GbT0Q9bUthh3bkSHvo0g9OqB
   +njBl4hCmveOdZFw9a7bG1Sya13Qa/PHzHtJZPQB6Iphvle830ZGuPnBg2gIkOprMdI14EEiQMd
   XwmJaE0FilgqAQoATA5tEgj2JngPXNGyBQVppo7aPpg3Ip/xTZqC3RUPOLwc/f1Ayqj6iEonbTm
   QAJOJbpo7QX2/2m3Cgee22wB2dc2YMCU0Aa+DKyCZzt6UW6ctWZNAG7lTcgMZ8kzcu54oolnAUo
   dd93R3DGH7PYXA==;
Message-Instance:  m=1;
 h=sha256:
   ptzjNWHQBmlk/IacwWbCLWeUnaTIERn12EdS3dOsmFo=:
   PQHT/O9XPRZy1PfNLgY0FNEUrh0ffAzl4Sd28o2T0Q8=,
  sha512:
   Z7tAV7NJY/W+7N/QINi4ysYrlY2Wt/rb/e/n5kF/aWfP5FD+a/wl7tA6VG5VoTTmn8VTEJTSb+0njQ9BaijD0Q==:
   +k27W45wrk4W6IJ2Vf27tkoKWvttcmXzprs4c+hAOk6NTYRT10YkD6Am9G677kSbK+PduDZ9wfZ7IjW2yvE4sw==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.com;
	s=s31663417; t=1798321090; x=1798925890; i=quwenruo.btrfs@gmx.com;
	bh=a5xKP6YH+GCsi9ICVzPNqpiwXP47Jv5oncnGY+Byc/s=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=VY2mbMOngKSqVsvsGFuhV7aZjScpQ9BfIdLgS3REbyd3jlDAOtcZwR5IjRIK15xr
	 Nk6/kTO3w9C4+jH2RX3XnMzXX8L1FL+jVkZNzezVbvcZd6CxSpoV4HroyOp6URZl1
	 Jvns10jw0NUpuFJZQc7CyVrOhVzhneCGvwUjqPF0wahte6ha2F+lM8LmplHbFaWVJ
	 nR3oWqTEyQwI1QohyylBXyiEQNkYEBKkrqbst6hENDQNtZpNdmiBV/TBjIsm4I9Yq
	 IQgFp0q1LYgGPz9li4Vf2jA7SPFgJOUntROU+B6p/ufn9oyj3bAQQhUzQ2fZ9L5DE
	 i/hNANedtVKBeewPAg==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.184]) with ESMTPSA (Nemesis) id 1MwQT9-1yZx2K3HIz-00ufYZ; Sat, 26
 Dec 2026 22:38:10 +0100
Message-ID: <08eb7dc2-8ab8-4451-8c4a-3903862488c6@gmx.com>
Date: Sun, 27 Dec 2026 08:08:06 +1030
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
Subject: Re: [PATCH] btrfs: fix qgroup reserved space underflow race
To: Umer Saleem <umer.saleem.lke@gmail.com>, linux-btrfs@vger.kernel.org
Cc: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>,
 Yifan Deng <cucdylandeng@gmail.com>
References: <20261225103929.364881-1-umer.saleem.lke@gmail.com>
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
In-Reply-To: <20261225103929.364881-1-umer.saleem.lke@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:0e7MncV+DgAmRk+W124PedbVvJXFo8GOnH3HCbkcyMkKhu3m+j/
 vzfH7rZImx7BBPyBuOFtO1AXrJB0PHWQ8Q1oqxMPk3TQMobNyfI9C76xT8eoh03rXJn2l8H
 cbWHtG1tuKaCM4C8gjGFiWV1JHMNMKSg5ZosA/EqgPDjVEbxmD/iLX2D3T4cc5AjnGrCyJg
 XIfZC0gZQw0zeF/3qp7LA==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:bdurzX5Sc2g=;QqYUCCA37AfltgkNig6Bjgh1UPT
 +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



=E5=9C=A8 2026/12/25 21:09, Umer Saleem =E5=86=99=E9=81=93:
> qgroup_reserve_data() sets EXTENT_QGROUP_RESERVED on the range before
> it adds the newly reserved bytes to the qgroup reserved counter. The
> paths that free reserved space clear the bits before subtracting the
> bytes from the counter.
>=20
> A buffered write reserves space in copy_one_range() before it locks
> the folio and the extent. Writeback of an earlier write on the same
> range can finish in between, clear the bits and free the reservation;
> the write then dirties the folio with no reservation. The next write
> sets the bits again, and writeback that completes the range before
> the counter update clears them and frees bytes that were never added.
> On CONFIG_BTRFS_DEBUG kernels this triggers the qgroup data reserved
> space underflow warning, and the reservation stays leaked until
> unmount reports "qgroup reserved space leaked".
>=20
> Use a per-inode mutex, qgroup_rsv_lock, around the bit update and the
> reserved counter update in qgroup_reserve_data(),
> qgroup_free_reserved_data() and __btrfs_qgroup_release_data().
> try_flush_qgroup() is still called without the lock.
>=20
> The unlocked window in copy_one_range() between reserving space and
> dirtying the folio is a separate issue, left for a follow-up.
>=20
> Fixes: 524725537023 ("btrfs: qgroup: Introduce btrfs_qgroup_reserve_data=
 function")
> Reported-by: Yifan Deng <cucdylandeng@gmail.com>
> Link: https://lore.kernel.org/linux-btrfs/20261223171714.1737730-1-cucdy=
landeng@gmail.com/
> Signed-off-by: Umer Saleem <umer.saleem.lke@gmail.com>

Please check the sashiko review, both points look valid to me, and the=20
concurrency one doesn't seem to be easy to resolve:

https://sashiko.dev/#/patchset/20261225103929.364881-1-umer.saleem.lke%40g=
mail.com

> ---
>   fs/btrfs/btrfs_inode.h |  3 +++
>   fs/btrfs/inode.c       |  1 +
>   fs/btrfs/qgroup.c      | 19 ++++++++++++++-----
>   3 files changed, 18 insertions(+), 5 deletions(-)
>=20
> diff --git a/fs/btrfs/btrfs_inode.h b/fs/btrfs/btrfs_inode.h
> index 289d29a25915..dc20e39f9487 100644
> --- a/fs/btrfs/btrfs_inode.h
> +++ b/fs/btrfs/btrfs_inode.h
> @@ -176,6 +176,9 @@ struct btrfs_inode {
>   	/* held while logging the inode in tree-log.c */
>   	struct mutex log_mutex;
>  =20
> +	/* serializes qgroup reserved space accounting with extent bits */
> +	struct mutex qgroup_rsv_lock;
> +
>   	/*
>   	 * Counters to keep track of the number of extent item's we may use d=
ue
>   	 * to delalloc and such.  outstanding_extents is the number of extent
> diff --git a/fs/btrfs/inode.c b/fs/btrfs/inode.c
> index 9f75a0bef4e4..fd08437e4340 100644
> --- a/fs/btrfs/inode.c
> +++ b/fs/btrfs/inode.c
> @@ -8122,6 +8122,7 @@ struct inode *btrfs_alloc_inode(struct super_block=
 *sb)
>   	ei->file_extent_tree =3D NULL;
>  =20
>   	mutex_init(&ei->log_mutex);
> +	mutex_init(&ei->qgroup_rsv_lock);
>   	spin_lock_init(&ei->ordered_tree_lock);
>   	ei->ordered_tree =3D RB_ROOT;
>   	ei->ordered_tree_last =3D NULL;
> diff --git a/fs/btrfs/qgroup.c b/fs/btrfs/qgroup.c
> index ab382f41957f..bf143008dfc8 100644
> --- a/fs/btrfs/qgroup.c
> +++ b/fs/btrfs/qgroup.c
> @@ -4182,6 +4182,7 @@ btrfs_qgroup_rescan_resume(struct btrfs_fs_info *f=
s_info)
>   #define rbtree_iterate_from_safe(node, next, start)				\
>          for (node =3D start; node && ({ next =3D rb_next(node); 1;}); n=
ode =3D next)
>  =20
> +/* Caller must hold @inode->qgroup_rsv_lock. */
>   static int qgroup_unreserve_range(struct btrfs_inode *inode,
>   				  struct extent_changeset *reserved, u64 start,
>   				  u64 len)
> @@ -4326,6 +4327,7 @@ static int qgroup_reserve_data(struct btrfs_inode =
*inode,
>   			return -ENOMEM;
>   	}
>   	reserved =3D *reserved_ret;
> +	mutex_lock(&inode->qgroup_rsv_lock);
>   	/* Record already reserved space */
>   	orig_reserved =3D reserved->bytes_changed;
>   	ret =3D btrfs_set_record_extent_bits(&inode->io_tree, start,
> @@ -4336,16 +4338,19 @@ static int qgroup_reserve_data(struct btrfs_inod=
e *inode,
>   	to_reserve =3D reserved->bytes_changed - orig_reserved;
>   	trace_btrfs_qgroup_reserve_data(&inode->vfs_inode, start, len,
>   					to_reserve, QGROUP_RESERVE);
> -	if (ret < 0)
> +	if (ret < 0) {
> +		mutex_unlock(&inode->qgroup_rsv_lock);
>   		goto out;
> +	}
>   	ret =3D qgroup_reserve(root, to_reserve, true, BTRFS_QGROUP_RSV_DATA)=
;
>   	if (ret < 0)
> -		goto cleanup;
> +		qgroup_unreserve_range(inode, reserved, start, len);
> +	mutex_unlock(&inode->qgroup_rsv_lock);
> +	if (ret < 0)
> +		goto out;
>  =20
> -	return ret;
> +	return 0;
>  =20
> -cleanup:
> -	qgroup_unreserve_range(inode, reserved, start, len);
>   out:
>   	if (new_reserved) {
>   		extent_changeset_free(reserved);
> @@ -4398,6 +4403,7 @@ static int qgroup_free_reserved_data(struct btrfs_=
inode *inode,
>   	int ret;
>  =20
>   	extent_changeset_init_bytes_only(&changeset);
> +	mutex_lock(&inode->qgroup_rsv_lock);
>  =20
>   	ULIST_ITER_INIT(&uiter);
>   	while ((unode =3D ulist_next(&reserved->range_changed, &uiter))) {
> @@ -4441,6 +4447,7 @@ static int qgroup_free_reserved_data(struct btrfs_=
inode *inode,
>   		*freed_ret =3D freed;
>   	ret =3D 0;
>   out:
> +	mutex_unlock(&inode->qgroup_rsv_lock);
>   	extent_changeset_release(&changeset);
>   	return ret;
>   }
> @@ -4464,6 +4471,7 @@ static int __btrfs_qgroup_release_data(struct btrf=
s_inode *inode,
>   	if (free && reserved)
>   		return qgroup_free_reserved_data(inode, reserved, start, len, releas=
ed);
>   	extent_changeset_init_bytes_only(&changeset);
> +	mutex_lock(&inode->qgroup_rsv_lock);
>   	ret =3D btrfs_clear_record_extent_bits(&inode->io_tree, start, start =
+ len - 1,
>   					     EXTENT_QGROUP_RESERVED, &changeset);
>   	if (ret < 0)
> @@ -4480,6 +4488,7 @@ static int __btrfs_qgroup_release_data(struct btrf=
s_inode *inode,
>   	if (released)
>   		*released =3D changeset.bytes_changed;
>   out:
> +	mutex_unlock(&inode->qgroup_rsv_lock);
>   	extent_changeset_release(&changeset);
>   	return ret;
>   }

