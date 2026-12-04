Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796342422;
	b=5GDT5FscsDnfGyX4EYqED5P19Xc++0aF2oJ2/y77AJgogm2MuP9H9x2vrTK+Id/q9C/C
	 94gZuZtbkqIHlGAWa1rvBO7eWwlfZJc1fT4jLcNuAUbSXh3WkDXoWKCLGqnMrvczK6gf7
	 SempGLSl/uHxeKJbZYPdB8qtNLRI6gq1q5HVFEeJHMqLjvJdm5ksEQydhhEpGMfDCxzL2
	 1kqvWv+lzZeC2yEc2m6VJCEZfB4GmZX0xkExvyPe8YUpN0wApAhRh/uJVcaTM6VdqrRe+
	 MhFbEejcnljo15hyTV+0dVytGiG2xJMGKojqKeLd5Pf/eLoXpE0gTapzhhlrnqQ5Hdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796342422;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=5ynf63vrqwpgaNa8xRDP85hfdMClGDCBfBU/hvhfT04=;
	b=Wu2xBe2bk410FCqxg/b5H26OQiRvn8w2xbecVlsH8KyFuyG0bJYkhKpQuoe611zAOeVu
	 2v6l/NSqdvXZ0rmIQYm5As/lT26LMP+UBmR89qWymI6CK3AEzKF29aOKKf6H1/PcVaBF6
	 MvbgX8KhKg1crqi442SOLM0irzCQfUziMfk90aYs5ta2RhoF/yRyInxf72TW5cv8TrjJg
	 HVR5VL8X+MIjlXc7zzLsFw4ED9JckV0JjYVEEC3eHSm5J2a+0fUb7OKGkEVgatOupUB+b
	 eVKrsJ+HJG8Jf50honxh2H+1896xttMo4bo3KicCGC1mcdR3XtngT3J2s0hOIgv1aPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.com;
	spf=pass smtp.mailfrom=gmx.com;
	dkim=pass header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=jpR2ZhS5;
	arc=none smtp.remote-ip=212.227.17.20
Received: from mout.gmx.net (mout.gmx.net [212.227.17.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A79FE606A338
	for <linux-btrfs@vger.kernel.org>; Fri,  4 Dec 2026 00:00:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A79FE606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=jpR2ZhS5
DKIM2-Signature:  i=1; m=1; t=1796342419;
 mf=PHF1d2VucnVvLmJ0cmZzQGdteC5jb20+;
 rt=PGxpbnV4LWJ0cmZzQHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.com;
 s=s31663417:rsa-sha256:DwJnGh4CBb/Dc9MlvVYh/LQU5Lc/
   qWCFel9Xu5fgDwd3en5HgMUMgHNqboCI25y447RHTWtjfK87HAm9z2FTMwAggxFtMEl+D9rbmgz
   oL4SQg2tJf/FLquv3R5/4PzDnYBfr33FRblYVqZkbNv8RNUe1EdDDcWrTUvD1RvQGvl/Uepi9Ok
   VMh7PJoVk/b6UIS7poUwnyxl54UmvUGIdV30rOmNYrkF32iAdoGXLE+vhZIBZf7cL2TiAlAHr0m
   gF1Gkc8tMYneuck/m1O5CLLKspl3CanDYkel5zOBKWlti5HFaPI/JMaI2qjHBIE8+P6xB/9hg3k
   s0uEBpYHl8P7GA==;
Message-Instance:  m=1;
 h=sha256:
   WOCeBEY/WkW+U4qK7yEohqgw5bPG6EsN952z+JJvqiY=:
   5uCIUjX2xwFA0yWIURt2SaJLRKzfGsSveeYjjujeaOQ=,
  sha512:
   pkSL4+4Fr6RHpXJ2hi3U0EjUYrDYothGOG7LHkiJHU0//TWTCz1ur+ORjwGAw2+JyW54qGHKXLwx8B6SuKaSjw==:
   xtx50bfwrgRIpLBr/BQZPkkUMl0bjEQ5xAAW+LHmVLXDnGVxVt5eD0+Xsgy61Mp67pl7Xc3A7fPrxdSpOS10aw==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.com;
	s=s31663417; t=1796342407; x=1796947207; i=quwenruo.btrfs@gmx.com;
	bh=5ynf63vrqwpgaNa8xRDP85hfdMClGDCBfBU/hvhfT04=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=jpR2ZhS5PFGSRiFjIL63UnxJgg5JOE95MmAv2sWz8pGoa4oSMs/E11YnhJ6XBZ2Q
	 fBHdDW3aBYYatyU0vLttbIFqg5ONjMABggVKOGOOfBLPQZAHrvgHeNYyMdXwQbUSU
	 lINs71iFv47ulAR3FB2RTR+SGC97dkYy+R+hP8X9ERno5EP58Oo24qICKezL0c0vR
	 kVuA6ufv271JUmkoA3v0aTXLDzqgAOcf03u1azQ/AFBvF06f4SlWcFF+uxCVteCI5
	 xg215Jiy+7h41RmSbgT5It7sOk3CFQkve46/dOxOeZxIzaKELi3zQvi9SyGkKbPx5
	 XBnZGv2RkpEWRzJUsA==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx105
 [212.227.17.174]) with ESMTPSA (Nemesis) id 1Mf0BG-1y5sS438Is-00Zpoa; Fri, 04
 Dec 2026 01:00:07 +0100
Message-ID: <ca6817e0-c8a3-4567-a787-4b0f434e2a34@gmx.com>
Date: Fri, 4 Dec 2026 10:30:02 +1030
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
Subject: Re: [PATCH] btrfs: add __GFP_NOFAIL to the kvmalloc in split_item
To: Boris Burkov <boris@bur.io>, linux-btrfs@vger.kernel.org,
 kernel-team@fb.com
Cc: Shakeel Butt <shakeel.butt@linux.dev>, Kiryl Shutsemau <kas@kernel.org>,
 Harry Yoo <harry@kernel.org>
References: <d70e510bb641c14e48c55a48cf4df518818bd03a.1796340717.git.boris@bur.io>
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
In-Reply-To: <d70e510bb641c14e48c55a48cf4df518818bd03a.1796340717.git.boris@bur.io>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:qJQTGsm9ChsRm24Txz2tnfuHMIpzPIsbhTyIyycsVWrUqwGgRBC
 8+iUX10W79k2T1IWVSf2do8aj5L6gSMUAS12yhxEZOl9ckjzTuU+xLmFTVOrCelVIiEzP5X
 Me0XMYqSU/pdfy9OztnNWpqQ0xZInfwZcoy3lVQOjAz/tFSJn04XaJdkwzhSydFKoATL8S3
 PbbJv2VBqb+SPgOCzlVLw==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:bJqpJDPKC2g=;B5RDTSn23CpzQlkX5YzAQhCdn/j
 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
 yykgIV8QSQvvS04yqD6gzOLO



=E5=9C=A8 2026/12/4 10:06, Boris Burkov =E5=86=99=E9=81=93:
> The recent patch
> b2ba99cf6f7b ("btrfs: use kvmalloc() for b-tree split_item()")
>=20
> improved the behavior of the split_item() allocation for allocations of
> order >=3D 4. However, we have observed that it seems to regress the
> allocations of order 2 that are more typical for btrfs with 4k page
> size, 16k nodesize and crc32c checksums (split_item gets called from
> btrfs_del_csums only currently)
>=20
> I believe that this is caused by kvmalloc having a path for failing
> allocations (regardless of order) when fatal_signal_pending() is true on
> the task as checked by vm_area_alloc_pages():
>=20
> if (!(gfp & __GFP_NOFAIL) && fatal_signal_pending(current))
>          break;

I agree with the analyze. Indeed this can lead to vmalloc failure=20
unexpectedly, and this NOFAIL flag is the only way to address it so far.

>=20
> reached by the following callchain:
> kvmalloc(item_size, GFP_NOFS)
>    __kvmalloc_node_noprof()
>      __do_kmalloc_node()
>      __vmalloc_node_range_noprof()
>        __vmalloc_area_node()
>          vm_area_alloc_pages()
>=20
> This results in the same signature of an ENOMEM abort observed in the
> original patch:
>=20
> BTRFS: error (device dm-3 state A) in btrfs_del_csums:1053: errno=3D-12 =
Out of memory
> Link: https://lore.kernel.org/linux-btrfs/2ab022c5c7e07345a9fc91915836cb=
d4ab2d25ef.1788819456.git.wqu@suse.com/

But I believe it's better to provide your own call trace.

The original call trace is from a workqueue, which should not got any=20
signal IIRC.

Otherwise looks good to me.

Reviewed-by: Qu Wenruo <wqu@suse.com>

Thanks,
Qu

>=20
> I believe we could attempt to also fix this by having a mempool for this
> csum deletion temporary item buffer, but save that for a follow-up since
> this is a narrow fix for an immediate problem.
>=20
> Fixes: b2ba99cf6f7b ("btrfs: use kvmalloc() for b-tree split_item()")
> Signed-off-by: Boris Burkov <boris@bur.io>
> ---
>   fs/btrfs/ctree.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
>=20
> diff --git a/fs/btrfs/ctree.c b/fs/btrfs/ctree.c
> index a70860bfd109..b05fc297ebea 100644
> --- a/fs/btrfs/ctree.c
> +++ b/fs/btrfs/ctree.c
> @@ -3943,7 +3943,7 @@ static noinline int split_item(struct btrfs_trans_=
handle *trans,
>   	orig_offset =3D btrfs_item_offset(leaf, path->slots[0]);
>   	item_size =3D btrfs_item_size(leaf, path->slots[0]);
>  =20
> -	buf =3D kvmalloc(item_size, GFP_NOFS);
> +	buf =3D kvmalloc(item_size, GFP_NOFS | __GFP_NOFAIL);
>   	if (!buf)
>   		return -ENOMEM;
>  =20

