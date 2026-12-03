Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796330736;
	b=wdwmy6yt/s8tAepBK0K03lvVVgUiRffta0rh0yjyJV7PYWvXsmkZlMDlvlpimZqu5g41
	 09D7hwKRYldCOJMkJ0P1AxHAl7pscN9Q7jC6jJjwEAhoMQfcd3x5NmmO7Bchmhv/ESW8Q
	 Po9taj8TOfpG5E3Dc/cIadqA+t6Mxkm6m2GHLGAZbpQlzFznpLv+3PQjoYpddpApyp7GW
	 rpuYxhMpMD41cv1I8yadsUS9DFW3Q0kDWV4gvKrLEg08TNIFbaH1fzW6npfG3AxD279Dh
	 0tdxscmOD6GzwBJLcZtb47LdOxI8It/hHZ5YPcHndyFNcz5Ypj22lctA8YH0606EFBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796330736;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=p75QieMJ5ysa1DT8SlYjQFNdx1ywTopPWyUS2njc4Gs=;
	b=PCnnbtnkUv9JRGujTuxiu9n+WuN4I2d4JreT43yuGIC3Pik9T24SvculeJs3HlCmODAJ
	 elc36DvkJShjTBb7bXsOjcoIsd+XZYeXlb5PrW1FvxzxdaJ9XatYhUsyEP2xgDt+b3yx0
	 vghGpHdJS7o1I35K+CGTRvpDvO/srdNPNjkTYWWGsXJ59AFkmg8rW5BHRK+y/PFl1riI9
	 vroBz74knbvRp0GElMxG1OZN7rUdjmuZJIzxIpqXlhB+KNFOJ0sd8bG9DpIpTLW7BseUW
	 5P+f+EW/RI1HQX7Hg9u/ld0iePnGj6nanV5qR/tAQ1wyaZOydfwahgLagflfNbHBI1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.com;
	spf=pass smtp.mailfrom=gmx.com;
	dkim=pass header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=Rn676lzD;
	arc=none smtp.remote-ip=212.227.17.21
Received: from mout.gmx.net (mout.gmx.net [212.227.17.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE946606A322
	for <linux-btrfs@vger.kernel.org>; Thu,  3 Dec 2026 20:45:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE946606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=Rn676lzD
DKIM2-Signature:  i=1; m=1; t=1796330733;
 mf=PHF1d2VucnVvLmJ0cmZzQGdteC5jb20+;
 rt=PGxpbnV4LWJ0cmZzQHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.com;
 s=s31663417:rsa-sha256:E6z5jCRXfKKd0F7vEIl4cSAY/kfJ
   XkPzGgZGZ78rId76crTZ8AdERKosp/sMicg1OtvW8ny71ikPbv8YEywBB4g8FZp7UPKTGT5Sejl
   pWXvn65uChJaU+hvCuZUHP+FAqUSodX9Cjvp17F7C316vgvCrSytbFEyfuwp54SgJ+V86DWQV75
   rrToZJBPJfxT5TFxYnn/vs+4EXqKH/3fI3k8NPRB9yLRtBZ69zThB8pkBy2FQWQ/+O3BVyl5Jdh
   RctMlxkjdyhxFmtiAhExVNbFcld2U4kx3fYhnd/KjCf6+5zEXkUGpCocuyxE3uyXUeofQTZGPbF
   adGC/JLfXh1hTA==;
Message-Instance:  m=1;
 h=sha256:
   W4+nenO9zZBvIVPqtp4PPOKoPFqf5VoXdayZNt1U4z0=:
   LHTMOAbWJ9AoNSiW7NopkufVBuypc0fcbguFsnr2VPM=,
  sha512:
   pgI0finIZ6IAfAsgZuROJWhPFTddKSbwicYqm/dbIyRk+BuI6q2NjLoTOuKr2//34hZUEj/XtVS8W8sMgJcSzg==:
   gyNN+fl7XWzwZiWiXd030n6RbQ8QiFv/46/gVlPu17/02ukM+cVDrSDHzuSPZIZCy9DvKMPolgfAbZhUnCAj3A==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.com;
	s=s31663417; t=1796330728; x=1796935528; i=quwenruo.btrfs@gmx.com;
	bh=p75QieMJ5ysa1DT8SlYjQFNdx1ywTopPWyUS2njc4Gs=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=Rn676lzDrvkP0/ZG7ssMxTOcvvk9wm3ShGCZx48Z/dIwc5evWyLiGK+azQg4KnRz
	 wOMRoHTSqbyRFO57081pQ3hXRY5JMyKBfyxmONE5nE23Gew3qBD3OVkCOU4CC2g1G
	 0fA9eH2vmDdZQzBJrOo1iRi5idIPd/ANFT+CmsfnmRS6Dugb8AJKbb8wiVYn/1Qne
	 XrNPAI5Ozn2tutP6Y2OnRYmkn3YRSizCfCl2G9cQxIhBKSveuCuZG/gyXtmCATeRO
	 6TK03L86Ke/76+MjMfOa8GblXVR0Ts7LE1Mf9IZXKxueZ88+bGzcGDTnhOA+u/JbL
	 7nj3jFE6tM/Rpbh/ow==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.174]) with ESMTPSA (Nemesis) id 1MWAOQ-1xxvX31hik-00TEJS; Thu, 03
 Dec 2026 21:45:27 +0100
Message-ID: <078fc574-2434-4df4-a9be-b7f92f677647@gmx.com>
Date: Fri, 4 Dec 2026 07:15:24 +1030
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
Subject: Re: [PATCH v2] btrfs: skip the subvol_sem write lock for a no-op
 subvolume flags change
To: karthickkumaran.asv@gmail.com, David Sterba <dsterba@suse.com>,
 Chris Mason <mason@kernel.org>
Cc: linux-btrfs@vger.kernel.org, Boris Burkov <boris@bur.io>,
 Leo Matrins <loemra.dev@gmail.com>
References: <20261203-btrfs-setflags-noop-read-lock-v2-1-f7465e59b04b@gmail.com>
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
In-Reply-To: <20261203-btrfs-setflags-noop-read-lock-v2-1-f7465e59b04b@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:qF+Ha30WNzDIOcJ5/of8X3hu7XoC9ka+qA/5WbTyEePZ1s+IaC+
 LlS0tDLOOM8+fMph8gZNxvNP7n2afbGaVLqqWDBJKZfREVlDBFe4ae++EASWgytmy4I+Fwh
 2KGpU4dHjl5h1LSneW5pylKFT/wK/hi3Jzk8gSTphMjZp6x5fL57niKxIp8b71V1kI3TfpY
 qf8hb/cdhdgoBwXTkmrhg==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:PftnlA3WxH4=;WPs81VBIWjtFuq+9KzjabJfYG1W
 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
 Vryn6D



=E5=9C=A8 2026/12/3 19:17, Karthick Kumaran via B4 Relay =E5=86=99=E9=81=
=93:
> From: Karthick Kumaran <karthickkumaran.asv@gmail.com>
>=20
> BTRFS_IOC_SUBVOL_SETFLAGS takes fs_info->subvol_sem for write and only t=
hen
> checks whether the request changes anything.  Subvolume and snapshot
> creation hold subvol_sem for read for the whole operation, which include=
s
> flushing delalloc of the snapshot source and committing a transaction.  =
So
> a request that changes nothing, such as clearing the read-only flag of a
> subvolume that is already writable, has to wait for every snapshot
> creation in progress.  While it waits, new readers queue behind it, so n=
ew
> subvolume and snapshot creations are blocked too.
>=20
> Do the no-op check with subvol_sem held for read instead, and take it fo=
r
> write only if there is something to change.  The flags may change betwee=
n
> the two, in which case the request is applied as if it came after the
> concurrent change, at worst writing the flags the subvolume already has,=
 so
> there is no need to check again under the write lock.
>=20
> Compare the whole requested flags against the current ones, obtained by =
a
> new helper that BTRFS_IOC_SUBVOL_GETFLAGS uses as well, so that a flag
> supported in the future is taken into account by the no-op check without
> having to update it.
>=20
> The check comes after all the existing permission and argument checks, s=
o
> no-op requests fail with the same errors as before.
>=20
> Signed-off-by: Karthick Kumaran <karthickkumaran.asv@gmail.com>

Reviewed-by: Qu Wenruo <wqu@suse.com>

Thanks,
Qu

> ---
> Changes in v2:
> - Do the no-op check only once, under the read lock, and drop the
>    duplicated check under the write lock (review feedback).
> - Compare the whole flags value through a new helper shared with
>    BTRFS_IOC_SUBVOL_GETFLAGS, so that new flags are covered automaticall=
y
> - Link to v1: https://lore.kernel.org/r/20261202-btrfs-setflags-noop-rea=
d-lock-v1-1-9e2152af7219@gmail.com
> ---
>   fs/btrfs/ioctl.c | 42 +++++++++++++++++++++++++++++++++++-------
>   1 file changed, 35 insertions(+), 7 deletions(-)
>=20
> diff --git a/fs/btrfs/ioctl.c b/fs/btrfs/ioctl.c
> index 3de41987b5f5..005789739ae6 100644
> --- a/fs/btrfs/ioctl.c
> +++ b/fs/btrfs/ioctl.c
> @@ -1321,20 +1321,35 @@ static noinline int btrfs_ioctl_snap_create_v2(s=
truct file *file,
>   					 readonly, inherit);
>   }
>  =20
> +/*
> + * Return the BTRFS_SUBVOL_* flags of a subvolume, as reported by
> + * BTRFS_IOC_SUBVOL_GETFLAGS.  Must be called with subvol_sem held.
> + */
> +static u64 btrfs_root_subvol_flags(const struct btrfs_root *root)
> +{
> +	u64 flags =3D 0;
> +
> +	lockdep_assert_held(&root->fs_info->subvol_sem);
> +
> +	if (btrfs_root_readonly(root))
> +		flags |=3D BTRFS_SUBVOL_RDONLY;
> +
> +	return flags;
> +}
> +
>   static noinline int btrfs_ioctl_subvol_getflags(struct btrfs_inode *in=
ode,
>   						void __user *arg)
>   {
>   	struct btrfs_root *root =3D inode->root;
>   	struct btrfs_fs_info *fs_info =3D root->fs_info;
>   	int ret =3D 0;
> -	u64 flags =3D 0;
> +	u64 flags;
>  =20
>   	if (btrfs_ino(inode) !=3D BTRFS_FIRST_FREE_OBJECTID)
>   		return -EINVAL;
>  =20
>   	down_read(&fs_info->subvol_sem);
> -	if (btrfs_root_readonly(root))
> -		flags |=3D BTRFS_SUBVOL_RDONLY;
> +	flags =3D btrfs_root_subvol_flags(root);
>   	up_read(&fs_info->subvol_sem);
>  =20
>   	if (copy_to_user(arg, &flags, sizeof(flags)))
> @@ -1352,6 +1367,7 @@ static noinline int btrfs_ioctl_subvol_setflags(st=
ruct file *file,
>   	struct btrfs_trans_handle *trans;
>   	u64 root_flags;
>   	u64 flags;
> +	bool noop;
>   	int ret;
>  =20
>   	if (!inode_owner_or_capable(file_mnt_idmap(file), inode))
> @@ -1376,11 +1392,23 @@ static noinline int btrfs_ioctl_subvol_setflags(=
struct file *file,
>   		goto out_drop_write;
>   	}
>  =20
> -	down_write(&fs_info->subvol_sem);
> +	/*
> +	 * Subvolume and snapshot creation hold subvol_sem for read for the
> +	 * whole operation, including a transaction commit.  Check for a no-op
> +	 * under the read lock, so that such a request neither waits for them
> +	 * nor blocks new ones behind a queued writer.
> +	 *
> +	 * The flags may change before subvol_sem is taken for write.  That is
> +	 * fine, the request is then applied as if it came after the concurren=
t
> +	 * change, at worst writing the flags the subvolume already has.
> +	 */
> +	down_read(&fs_info->subvol_sem);
> +	noop =3D (flags =3D=3D btrfs_root_subvol_flags(root));
> +	up_read(&fs_info->subvol_sem);
> +	if (noop)
> +		goto out_drop_write;
>  =20
> -	/* nothing to do */
> -	if (!!(flags & BTRFS_SUBVOL_RDONLY) =3D=3D btrfs_root_readonly(root))
> -		goto out_drop_sem;
> +	down_write(&fs_info->subvol_sem);
>  =20
>   	root_flags =3D btrfs_root_flags(&root->root_item);
>   	if (flags & BTRFS_SUBVOL_RDONLY) {
>=20
> ---
> base-commit: 14bf1d1d36414abf5f7f5b8e69a1810617c5f22f
> change-id: 20261202-btrfs-setflags-noop-read-lock-ece18e944d35
>=20
> Best regards,

