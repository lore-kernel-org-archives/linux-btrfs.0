Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798195073;
	b=Nxq9f1hFNXSHoaB4dFRGnBqOUHBecOlI3LtxGGa5OZCiESOReuJuFM8gxc3qCTQ4DLKZ
	 SDdVNmBcWfYOwhp3ef3RJN/WxVAWIzHMTQnkpmltjA70YgHoPSs367UB2QW8o+3R4Vifx
	 z5iQAK4V6o7y6Nnw7TrkfRSMO40pQ++3hNA0jvl7KBP8p3Lq63oyysvjmcPGzCNUFI7Gy
	 QS1AYOtoFbvdajJVtKIDkK1Vv/w//L1Cf/DglIb5OGlQTllNUIgRJZF5NghiVnQQdlQ9I
	 hm4Q71krHHNNO5KbRGubz+J7DBpkCQFs/JkkUtbDIHJeYcmDX79zWEAFmGS+N5sQ+EA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798195073;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=3473qyWZtpJiSNHX/o7L/yjsSA8zYc+dsx3rdbBeteE=;
	b=J/+tLAyhqZPoVVULH7DYIeBslUJ9i1x2ZTZwpAzxkR+pOehOijJhb0/yTz24DEbMo2EE
	 1VSvzcAjWQCA8vhpdap1CiYiUac3sQrwHCtyAb6da+/8Zdf3Z6cr7OgoxjpjcSOQ5e3VW
	 y6mqnHrQWgvslYNAf+z6rkeKVG94wqD4DyRAa/jKCyWqNFLlcakCYVC6V3naMtMMUDGuN
	 Z1aJWjNPU92zwOZvg44tsGwG5ZVs+iDu3ieSIOusBdBT2YH9AclfqQLrKJabihvEGtpkD
	 ijaWkZL7gB5nI10KWTuEWavHLgh8VRzFtzeRGKiQJ6DXTeHLXI37n0SPUBDwimvSACA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.com;
	spf=pass smtp.mailfrom=gmx.com;
	dkim=pass header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=J28Y22KX;
	arc=none smtp.remote-ip=212.227.17.21
Received: from mout.gmx.net (mout.gmx.net [212.227.17.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9651A606A31A
	for <linux-btrfs@vger.kernel.org>; Fri, 25 Dec 2026 10:37:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9651A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=J28Y22KX
DKIM2-Signature:  i=1; m=1; t=1798195070;
 mf=PHF1d2VucnVvLmJ0cmZzQGdteC5jb20+;
 rt=PGxpbnV4LWJ0cmZzQHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.com;
 s=s31663417:rsa-sha256:iJexSHpxEosbaGlHCpaDe+GLOAYc
   vS9tuQUPVP//iUEWU3fKj8+iyuZH2C7tRk/sShvWGl7bRl+oo6RODOQoJz7ErR0W62Ye6XhGN7h
   7c+dKBdmvS5gAo/Sjga9nlUnhnnq5lWz7u9W9DtHi0/2bjY2P+IflbrpvIS/eDVjC8f5t4wdE3R
   wMRHNjo3sjKJYnfkgp+B5UhfG9SNRnFvOdxaWvNqPMGx7sSbg7iehbJHRjKTINew1aHlO1qTxXo
   F3eM760Ag0Gr9lIXVs7Gdsix1aCeiohnBgnu8JMP+FahyfGaAx0b0ar330Nfskha57RORTKT5dd
   3SctruMAPX06oQ==;
Message-Instance:  m=1;
 h=sha256:
   VRrqUjOGrJ+bSg2JiRuIwCRp9LzHkX6v/dStxJdXfVg=:
   YqfWOmTgEOX1eTlBs0oBOsHTzLR6/OFBdfvtDrz29yE=,
  sha512:
   SuT6Xt+S8klY5Fb1Espumr1a70H/8l+Hw/upRUknpxuVxarrp+M0Lk23/P9URHsRzgWz8jFcx8TOnjZss0yJJA==:
   R8QoqLrtNG6mlYYHtPoKGKS6lHwNurPFfUkevJG9UtLMUrpcqw1hDOOGTAL182pUXu4wRxU4UnP5pRt8DpDGUw==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.com;
	s=s31663417; t=1798195070; x=1798799870; i=quwenruo.btrfs@gmx.com;
	bh=3473qyWZtpJiSNHX/o7L/yjsSA8zYc+dsx3rdbBeteE=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=J28Y22KXwlnxg6RQ1jOkfmKFRM6TDClwpFumSUum6a9jAW4N1fIi+ncfkBAPW0NG
	 qcEZYQp60w7fvWsqmUy0Vd4sApnUX7f96kWkwFLWd/i0UuIbmZWNzOm2Fx5CcTlIo
	 OUiv3Cc69k6WADmWecwtW9aPDo9Af09u0eR4mPLyjEJ3Gfh3ZUACzPOodbywqJAwX
	 FyVK6XXNgRfiysjZPx7nAf9MB2UITS1BMaVh2a+WnRiEgZ5t+QM72UbRqaiARUW74
	 3e5qvTcm0A5lTsvzPpJiINSGNseiaR5HCZ8WhgYd/T4ibj/Cx7NBCvIEV4YZlNBRZ
	 TmwTS/c5cj55r+0zpw==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.174]) with ESMTPSA (Nemesis) id 1MFbRm-1xYqWp1rtW-0070dc; Fri, 25
 Dec 2026 11:37:50 +0100
Message-ID: <582f8b35-a087-4554-8988-ae88bb832f25@gmx.com>
Date: Fri, 25 Dec 2026 21:07:46 +1030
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
Subject: Re: [PATCH 1/5] btrfs: fix BTRFS_IOC_GET_CSUMS returning a positive
 value on success
To: Vineet Thakran <vineet789thakran@gmail.com>,
 David Sterba <dsterba@suse.com>
Cc: Chris Mason <mason@kernel.org>, linux-btrfs@vger.kernel.org
References: <20261225095347.238549-1-vineet789thakran@gmail.com>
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
In-Reply-To: <20261225095347.238549-1-vineet789thakran@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:nm/kKr7hN0qF+5pNvoRcDjpnfVip2jziK2ERmcmluOOvHDVUZDj
 tB9zz/s+iqZqAtHRHH4kPs3O3xcHww5Fo70ScI/PhU8ZMXapcvD9UsMxVhmojoiyELE3LjL
 isR+IlvdRq0o5tt8EWLCSf7Z5k6A8sWQnW2My98BVoYUQ0GXCRMqzS4G+k2Hj8kEkppIsyC
 2FwXx5VWiHzNo7UeY++Tw==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:WMqRkrUjOmo=;1NGRCYt5LkBhBgXOxO070s0tq3u
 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

The title shows there should be 5 patches, but lore and btrfs ML only=20
got the first patch.

Is there something missing?

=E5=9C=A8 2026/12/25 20:23, Vineet Thakran =E5=86=99=E9=81=93:
> btrfs_ioctl_get_csums() reuses 'ret' from the last btrfs_search_slot()
> or btrfs_next_leaf() call in the main loop. Those functions return a
> positive value when no exact key match was found, which is a normal
> outcome of the search, not an error. Several of the loop's success
> exits (a full output buffer, a pending fatal signal, or simply running
> out of extents to report) jump to the done: label without resetting
> that value, so the ioctl can return 1 to userspace on a perfectly
> successful call.
>=20
> Any caller that checks the return value with the usual "!=3D 0 means
> failure" convention misreads a successful, if truncated or
> EOF-terminated, result as an error. The already-written args.offset,
> args.length and args.buf_size are correct and should be trusted
> instead.
>=20
> Reset ret to 0 at the done: label, which is reached only on success;
> all error paths return through out_unlock without going through
> done:.
>=20
> Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>

The code looks fine to me.

Reviewed-by: Qu Wenruo <wqu@suse.com>

If this is only intended as a single patch, then I can merge this.

Also I will add the following fixes tag at merge time:

Fixes: c6153ed23ed6 ("btrfs: add ioctl GET_CSUMS to read raw checksums=20
from file range")

Thanks,
Qu


> ---
>=20
> Notes:
>      Testing
>      -------
>      Kernel: linux-next 20261211 (7.4.0-rc6-next-20261211), arm64, KASAN
>      (generic), KMEMLEAK, PROVE_LOCKING. Built and run under QEMU
>      (qemu-system-aarch64, virt machine), 256 MiB btrfs image on a loop
>      device created with mkfs.btrfs.
>     =20
>      Compile-tested with checkpatch.pl --strict (0 errors, 0 warnings).
>     =20
>      Test program: a small C reproducer that opens BTRFS_IOC_GET_CSUMS
>      against three layouts and prints the raw ioctl() return value:
>        [1] an empty file, query [0, 4096)
>        [2] a 4096-byte file followed by a sibling file (so the next btrf=
s
>            tree key in the same leaf belongs to a different inode), quer=
y
>            [0, 8192), i.e. past the file's single extent
>        [3] a 1 MiB sparse file, query [0, 4096) over the hole
>     =20
>      Before the fix (commit prior to this one):
>        [1] -> 0
>        [2] -> 1   <-- BUG: success reported as if an error, no -EFCSUM e=
tc,
>                        just a bare positive errno-looking value
>        [3] -> 0
>      Root cause: scenario [2]'s query lands past the file's only extent.
>      btrfs_search_slot() returns 1 (no exact key at that offset), the lo=
op
>      backs up to the previous extent item, finds it doesn't cover
>      cur_offset, steps forward again, and the next key in the same leaf
>      belongs to the sibling file's inode. The code breaks out of the loo=
p
>      without resetting 'ret', which still holds the 1 from
>      btrfs_search_slot(). It then appends the trailing implicit-hole ent=
ry
>      (unaffected by ret) and returns ret=3D1 to userspace, even though
>      args.buf was filled in correctly and the operation fully succeeded.
>     =20
>      After the fix (this commit):
>        [1] -> 0
>        [2] -> 0   <-- fixed
>        [3] -> 0
>     =20
>      What is NOT covered: no live hardware or multi-device/RAID btrfs se=
tup
>      was used; only a single-device loop image. The scenario reproduced
>      here (a search landing on a different inode's key within the same
>      leaf) is one way to leave 'ret' positive; the fix (reset ret =3D 0 =
at
>      the done: label, the single place every success path reaches) is
>      unconditional and covers every other stale-'ret' path through the s=
ame
>      label, not just the one exercised by the reproducer.
>=20
>   fs/btrfs/ioctl.c | 1 +
>   1 file changed, 1 insertion(+)
>=20
> diff --git a/fs/btrfs/ioctl.c b/fs/btrfs/ioctl.c
> index 58ce10c6c857d..25acbc886cc17 100644
> --- a/fs/btrfs/ioctl.c
> +++ b/fs/btrfs/ioctl.c
> @@ -5609,6 +5609,7 @@ static int btrfs_ioctl_get_csums(struct file *file=
, void __user *argp)
>   	}
>  =20
>   done:
> +	ret =3D 0;
>   	args.offset =3D cur_offset;
>   	args.length =3D (cur_offset < end_offset) ? end_offset - cur_offset :=
 0;
>   	args.buf_size =3D buf_used;

