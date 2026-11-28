Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795901143;
	b=zAlwr+v/TMg24Z/wOHRElt4vmchsWN4/A01Vh9WVHWI+O9yjgX8oOhgFAeNqatWKcPPA
	 qkxzhcjEuXgO3W39f4o24H9dT1l7pvJ7ZrGbAA6GjT1LekfOn4xB4of6uzNGOe1s1DJi8
	 4olPKzvyibRBcBTiViue0r6hU0O8ElW9Nc3HtpxbGBdGtfm7rkqai9SGokhjvvDY1EYn7
	 i8GUHFOr0TJA/mMUXUiGSm0SrJ5YwoPfyD4MbCTmeSbf4361/k/Rd1v4FsJzs4cwmvAkh
	 3QrBIDFVPwugnx5ynTNDOm3PpN8Kk0HNAY6lcI3sPcR4OsJjhZKAubv+6Z0uBLt0kxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795901143;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=qtdTXSJ/eXchNRqF8DuoR4WEwK83dfuIuzonO4w8m9Q=;
	b=aPFiJWruFtFYuYGl4bZWxMK8+qXADIA8krnLoSgApOXR89fsQQAiYVnMYCOKykvw1/0s
	 RG3nw/6wI5K+Z676bVMRZM9U48i3sidm5CzJKPoFfWrE86KsBfwb9iq/NVLarQ2bxrbKI
	 oKblbYFf4fUo+WH+5zJLlJqyLpj4zWe2vCpHIiXq0mEtuF9hzIZuX4tqnk3YL2AUMAJlw
	 T9TbiL3BQlu5Osej/4CLFoSHcTct0DZ4A/+IzzfIszQxiuZONIUzkQcaMZ2JCHeFYNfpW
	 Ap8VlMJ6ubemoz30NiHM4BH8I8JrixMTUKeOeJUuylFbfDx/ZFHW/loNzVoMtCdyPKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.com;
	spf=pass smtp.mailfrom=gmx.com;
	dkim=pass header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=KsxEzluh;
	arc=none smtp.remote-ip=212.227.17.20
Received: from mout.gmx.net (mout.gmx.net [212.227.17.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA8A5606A31C
	for <linux-btrfs@vger.kernel.org>; Sat, 28 Nov 2026 21:25:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA8A5606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=KsxEzluh
DKIM2-Signature:  i=1; m=1; t=1795901140;
 mf=PHF1d2VucnVvLmJ0cmZzQGdteC5jb20+;
 rt=PGxpbnV4LWJ0cmZzQHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.com;
 s=s31663417:rsa-sha256:cZ63RoCL5tPBWAIXNlWlXogGUWNa
   nem9MqRyQnuFY82/7m68Cy0zuAhtdCWmPaZS5q08cOab7NU4F5nRbmXlJH8MED4s7Ma2yidCY0z
   Cz/llxR1hTZaAC8iV2XYelnYoofDaotSbBFkJS2c0CMMBmTMm8Aeq51VISiyz4rzJ5xPOqFHPM6
   vw7aWc8pQL/QbHs3JexPVWYHQtBHqU4gHK7EUu2QrtYaGAxYba3vhWKmPlDE0TG0pNXr8kcurfc
   W1WPG9XvLHSKjdua24QR2QAoSTy35qpCRcq19PCLyJ0sMUtAU8ZQ/tcnGIpf3VDKv/r9XkmpoZU
   /t4TbGCsTZdsMA==;
Message-Instance:  m=1;
 h=sha256:
   6cu+AqCIk6RyLqwIOiRCKnVKVkLFhKd634bubuhwJnA=:
   f5Xp0xf7L3QuFL1ER17KuxgNgjWktAEs1+YWflfkbxs=,
  sha512:
   hDGPnLOuiw9I1RnDMMHQvEqeSBjsewTwbPaAtSNJn69rYKASpqAKZ8K6oh2Dcx6owij1bYR3bDoN/7RLOkKLxg==:
   asvfHA6itIABfnixIqAHLQPc2SVJ/00AKaF5TkQY/yaR/6BP7FjQG4pC7LGH7CuA1R1lZjdxniMldeTf5uVJ9A==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.com;
	s=s31663417; t=1795901137; x=1796505937; i=quwenruo.btrfs@gmx.com;
	bh=qtdTXSJ/eXchNRqF8DuoR4WEwK83dfuIuzonO4w8m9Q=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=KsxEzluhMhb2xPAKnm05CyKCtGvZljC8mSaaBEaHxEzovWydgW/0MLL/qUTxNWhU
	 oUuZbkJ7H7HB1HStIJ/yF74VJaBWSR/YoWwxheB5tZiG0+qhffa9x1Cy6ACDhE2EG
	 TM0AgBE98gbWy+icL111Z0Jy/IKgL5cnvCkp8ggF1uv7I66eOsb4AHCPgkpqbh0pe
	 8Ho3tEeD12Wz77DPHXsZvBht4xV81TccHmJO9gjSy/X3BHczQJPlcembxdEzszUw6
	 Jz1a9ibckeuttyom8ZKtG565LbiOcu6mXUSjYx/rfNpv/WZU/p+AZxVV1xpt9pAhD
	 njZgnQ3FPi6FgmaVqw==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.174]) with ESMTPSA (Nemesis) id 1MF3DM-1xiTcG0xYG-009USO; Sat, 28
 Nov 2026 22:25:36 +0100
Message-ID: <e66797bc-2e9e-44f2-b516-beed52bbe5af@gmx.com>
Date: Sun, 29 Nov 2026 07:55:32 +1030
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
Subject: Re: [PATCH] btrfs: don't count skipped extent maps towards the fast
 fsync limit
To: Muhammad Umer <mumer.mobi@gmail.com>, linux-btrfs@vger.kernel.org
Cc: dsterba@suse.com, mason@kernel.org, fdmanana@suse.com, wqu@suse.com
References: <20261128210407.26387-1-mumer.mobi@gmail.com>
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
In-Reply-To: <20261128210407.26387-1-mumer.mobi@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:RDZOz4/eUU0C0rRXq0TzP9sKNfOJtYytiOCIvzNVzxRHtzQOcKF
 fhc4n35VX6uC0+LxegDHmrQ7CSVPW3krxTmLqvQOKhPaaqttFe+tonKz+dtEF8HXe9d14dT
 Zhw2fFdW7iAVVmfg7xxBUAgO43u+fQKGPZ+PObuLyHRrM/jfNqHCBdq3NIs6FiWYppez6+r
 AkY7dN2LHBSUlAxgYx0xQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:CS7Bg0efpYQ=;hPV+wRPrG/2/OMMRS9bSdZMSSYq
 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
 YxPICD1+N1qTSFEwOCAWo=



=E5=9C=A8 2026/11/29 07:34, Muhammad Umer =E5=86=99=E9=81=93:
> Commit 4ef2c403d24c ("btrfs: increment extent count once when logging
> extents during fast fsync") dropped the second increment of num and
> halved the limit to 16K. That keeps the limit for extent maps that get
> logged, but the remaining increment happens before the generation check,
> so extent maps from past transactions, which are skipped, now count
> against a limit half the size.
>=20
> Those extent maps stay on modified_extents until the next fsync, so a
> file with more than 16K extent maps written since its last fsync, in
> previous transactions, now gets -EFBIG and a full transaction commit on
> fsync. Before that commit the same happened only above 32K.
>=20
> Move the check after the skips, so only extent maps we are going to log
> count.

That's all your commit message needs.

>=20
> Reproducer: write a file densely and fsync it, overwrite N 4K blocks at
> an 8K stride, sync, then overwrite one block and fsync. Transaction
> commits during the last fsync:
>=20
>    N        v6.18   v7.4-rc3   v7.4-rc3 + this patch
>    15000    0       0          0
>    18000    0       1          0
>    31000    0       1          0
>    34000    1       1          0
>=20
> Fixes: 4ef2c403d24c ("btrfs: increment extent count once when logging ex=
tents during fast fsync")
> Signed-off-by: Muhammad Umer <mumer.mobi@gmail.com>
> ---
> Also tested on 7.2.15 with 4ef2c403d24c backported: commits during the
> final fsync were 0/0/1/1/1/1 for N =3D 8000, 15000, 18000, 25000, 31000,
> 34000 without this patch, and 0 at every size with it.
>=20
> With this patch extent maps from past transactions don't count at all,
> so N =3D 34000 no longer commits either (v6.18 did). Happy to keep them
> counted against the old 32K limit instead if that is preferred.
>=20
> Reproducer: https://github.com/mumer2834/btrfs-fsync-efbig-repro

The remaining, including the things below the "---" line is unnecessary=20
LLM garbage, it doesn't contribute to the fix or anything.

>=20
>   fs/btrfs/tree-log.c | 20 +++++++++++---------
>   1 file changed, 11 insertions(+), 9 deletions(-)
>=20
> diff --git a/fs/btrfs/tree-log.c b/fs/btrfs/tree-log.c
> index 62d94d1a0..f69d25692 100644
> --- a/fs/btrfs/tree-log.c
> +++ b/fs/btrfs/tree-log.c
> @@ -5344,11 +5344,21 @@ static int btrfs_log_changed_extents(struct btrf=
s_trans_handle *trans,
>  =20
>   	list_for_each_entry_safe(em, n, &tree->modified_extents, list) {
>   		list_del_init(&em->list);
> +
> +		if (em->generation < trans->transid)
> +			continue;
> +
> +		/* We log prealloc extents beyond eof later. */
> +		if ((em->flags & EXTENT_FLAG_PREALLOC) &&
> +		    em->start >=3D i_size_read(&inode->vfs_inode))
> +			continue;
> +
>   		/*
>   		 * Just an arbitrary number, this can be really CPU intensive
>   		 * once we start getting a lot of extents, and really once we
>   		 * have a bunch of extents we just want to commit since it will
> -		 * be faster.
> +		 * be faster.  Only count extents we are going to log, extent
> +		 * maps from past transactions are skipped above at no cost.
>   		 */
>   		if (++num > SZ_16K) {

It will be much simpler just remove the "++" part, and add a dedicated=20
num++ in the end, other than moving all those code around.

>   			list_del_init(&tree->modified_extents);
> @@ -5356,14 +5366,6 @@ static int btrfs_log_changed_extents(struct btrfs=
_trans_handle *trans,
>   			goto process;
>   		}
>  =20
> -		if (em->generation < trans->transid)
> -			continue;
> -
> -		/* We log prealloc extents beyond eof later. */
> -		if ((em->flags & EXTENT_FLAG_PREALLOC) &&
> -		    em->start >=3D i_size_read(&inode->vfs_inode))
> -			continue;
> -
>   		/* Need a ref to keep it from getting evicted from cache */
>   		refcount_inc(&em->refs);
>   		em->flags |=3D EXTENT_FLAG_LOGGING;

