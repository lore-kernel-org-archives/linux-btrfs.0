Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797718250;
	b=JD6ioe+Emz9p1GRKqzycr+lYdWtm50Jcg7IF00GD1PB7l2ITIR1PvGWnQLurAKZeroxd
	 avhlkLpU/xm3bZyq+OV82NbG7pb8Uo9TnX4FVHodRukfcZEfVUYmJI8kwgKF7AtIEX78y
	 J/VzKtXppDKVk14ZRzERZmXvXllAy19abp1XxdlU+tJQBycylGFfm2kvRdZbrKDutI4Bp
	 t5MduuqMb6b1pBtkLjwpAARdwqwqBZdQDrm5bx3NoXDuEZtsGXMfHM5yiAKNehr4cKDc5
	 6MsPQPMwie/avhCrcfxrriAbCDDLZKwYpubz0TSq0id7IQz+pPEuCaSHJ/VxSXf0HwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797718250;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=iOB1ir/2sdZJuRYw49NbBdKxkUH5+iyNmj2zaViVVPo=;
	b=pUXvlJIJT7Rbb/KIFQgE2OeWzRy70QnrFG9jaOQeMc7cFmnJryIuo5OFwW9QS6oFJZyJ
	 7U/fUAseBCknJ9vZ371XtPx02UHpeJAtciCTWCtElz9N6jOKqSYt122tg5eo6lbwKesXj
	 /KxoPXGA0GPM8yO75ZG1OLBrv7bUnf2lUeYVSJGihC+YFk+3NGG7Reyo2ADJS3TntfDua
	 ZhWHX/NDX/JxBm6t3fUagFR+rmY0gsbS+RGW1MPMPAJ+oQf0ka4NtiWf4QxOMoD+7sybp
	 A5Lk1hvlXUqfTNdjAWOIOb5bQcFVpPOOiba3v6Kv1PWa1jpERNAkkOmYfj7kub5rvhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.com;
	spf=pass smtp.mailfrom=gmx.com;
	dkim=pass header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=SU6AyIXz;
	arc=none smtp.remote-ip=212.227.17.21
Received: from mout.gmx.net (mout.gmx.net [212.227.17.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9051F606A32F
	for <linux-btrfs@vger.kernel.org>; Sat, 19 Dec 2026 22:10:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9051F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=SU6AyIXz
DKIM2-Signature:  i=1; m=1; t=1797718247;
 mf=PHF1d2VucnVvLmJ0cmZzQGdteC5jb20+;
 rt=PGxpbnV4LWJ0cmZzQHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.com;
 s=s31663417:rsa-sha256:OvyHRXNamWZ57W9MRhsuRMHG6tiZ
   sosalRQpBHwg/MnrJ05D80AJvyLY0rFcjVAFhe4oXQ+zy10U5+hW+ObFL+/rSY2GtnBADlyFxhO
   KjmyDbvco7jAX73kFAoTxBURz90kZG+n+Hid2HBNGBniH2UN2En3k1ttrt0qkz+yCHOSGbefWPm
   7lYF2TCKSkQMqHjzqM4mvAAymqpKmJbJAGpUdSb40myl6DBQ/Ib287OylyiIxVALsltsZ3kgz0V
   mXhZNgkpHeh1wTyWiZBfrgQSoPYW9FIdwHq+GAzOgoS4Vz5CF7GpiE+B43sV4oYSBeIG5I1urlJ
   WhqmatK2/2hZZw==;
Message-Instance:  m=1;
 h=sha256:
   hYcTkKVi6FML9OQt9xJnwqakmFRN2FtDgk+m1Lr1tbI=:
   +bDZutxqgHTXGJtRQS8LuAPiyFDSeEhuOyZjsyWhIP4=,
  sha512:
   X8yPligPOhFv7t3R+eN7oCag0HcenxwaTy2ZCPv5YSH6hV8si6NY3fuVpkVj/ey45uvlX7ktlzN1ng228cwwQA==:
   XN0zRRzmAFW+q/+kjgjCGgki5ze60uxtTsKPHt+iFqKygPtHzTO9ERZGVEZeI/gR73y41ogtACh84VIcTgjfOA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.com;
	s=s31663417; t=1797718243; x=1798323043; i=quwenruo.btrfs@gmx.com;
	bh=iOB1ir/2sdZJuRYw49NbBdKxkUH5+iyNmj2zaViVVPo=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=SU6AyIXzTqfZiLvSsNqu981I8xSxef5N3s9h6G6lclj4UR9R/AiquL7o557X8/ZI
	 JQU89ARrYsknDDn2yi9z+6OIMtq0tw2Pc9X2byhzg+xk6h4lZWTx8nt5KYjPcz4To
	 0l48XrbOPTLQaGkYoU2bIhIl2PRSzB/M1RioUnbYwySLEfGKVGyuW1T8Be48h7zaS
	 J6TGYcjLlBozrLj+gBe1RS+DjgKE5QFEeLsQrsLP9rI0b1xkEU8tzS9q1Qjua4Mka
	 HN/XpsrBBn+JV+8CwwfT9jCcLDOjnoUU8uX2UQd1ucnJEX3D0Hy00da0p72lVKXxa
	 BqcSidNGaIPMyywdPg==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.174]) with ESMTPSA (Nemesis) id 1N0G1n-1yYXjx3qwJ-014FVp; Sat, 19
 Dec 2026 23:10:43 +0100
Message-ID: <4689f2c7-2870-486d-a615-2abdf51af54c@gmx.com>
Date: Sun, 20 Dec 2026 08:40:39 +1030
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
Subject: Re: [PATCH] btrfs: fix use-after-free in btrfs_remove_free_space()
To: fdmanana@kernel.org, linux-btrfs@vger.kernel.org
References: <7785a08ef649ed5266dfa45d85895b976ab2178f.1797698884.git.fdmanana@suse.com>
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
In-Reply-To: <7785a08ef649ed5266dfa45d85895b976ab2178f.1797698884.git.fdmanana@suse.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:Dktv414JJC15OChKXcinhlC5NyiTVQsX2Sc0iSirQfDPj2+KLOP
 9d2F+WSFi6G64B0V+5m/3j49FQOZ94ZA3UW9quGpZzua0t7nyEoN5jptF64ZDWcsSXaBwfu
 Ou0flAh8oNOW3sMvrWoN18To2XdiED3G4iLDd0TWh5CWCcTJiUV2zJBxnRt26DPc5tUnSWL
 uHWWWPbO2rNuzCmlH/bpw==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:azZNR646SXE=;Q8hH6IbbGm1NY8lYUF3YIGut2VD
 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



=E5=9C=A8 2026/12/20 03:20, fdmanana@kernel.org =E5=86=99=E9=81=93:
> From: Filipe Manana <fdmanana@suse.com>
>=20
> When removing a range from the middle of a non-bitmap (extent) free spac=
e
> entry, btrfs_remove_free_space() shrinks the existing entry to the prefi=
x,
> re-links it into the free space cache with link_free_space(), and then
> drops ctl->tree_lock before calling __btrfs_add_free_space() to add the
> range for the suffix. However we pass info->trim_state as the last
> argument to __btrfs_add_free_space(), and since we have released the loc=
k
> ctl->tree_lock, 'info' may have been freed by a concurrent task doing an
> allocation, resulting in a use-after-tree.
>=20
> Fix this by saving info->trim_state in a local variable before releasing
> the ctl->tree_lock lock and then pass that as the argument to
> __btrfs_add_free_space().
>=20
> Fixes: a7ccb2558524 ("btrfs: keep track of which extents have been disca=
rded")
> Reported-by: Yifan Deng <cucdylandeng@gmail.com>
> Link: https://lore.kernel.org/linux-btrfs/20261219061416.3847724-1-cucdy=
landeng@gmail.com/
> Signed-off-by: Filipe Manana <fdmanana@suse.com>

Reviewed-by: Qu Wenruo <wqu@suse.com>

Thanks,
Qu

> ---
>   fs/btrfs/free-space-cache.c | 3 ++-
>   1 file changed, 2 insertions(+), 1 deletion(-)
>=20
> diff --git a/fs/btrfs/free-space-cache.c b/fs/btrfs/free-space-cache.c
> index 4f2954234fc4..a569566f117a 100644
> --- a/fs/btrfs/free-space-cache.c
> +++ b/fs/btrfs/free-space-cache.c
> @@ -1635,6 +1635,7 @@ int btrfs_remove_free_space(struct btrfs_block_gro=
up *block_group,
>   			goto again;
>   		} else {
>   			u64 old_end =3D info->bytes + info->offset;
> +			enum btrfs_trim_state trim_state =3D info->trim_state;
>  =20
>   			info->bytes =3D offset - info->offset;
>   			ret =3D link_free_space(ctl, info);
> @@ -1656,7 +1657,7 @@ int btrfs_remove_free_space(struct btrfs_block_gro=
up *block_group,
>   			ret =3D __btrfs_add_free_space(block_group,
>   						     offset + bytes,
>   						     old_end - (offset + bytes),
> -						     info->trim_state);
> +						     trim_state);
>   			WARN_ON(ret);
>   			return ret;
>   		}

