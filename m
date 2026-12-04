Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796359313;
	b=ne/ZIMmhavP+yvNaBE2/+2rIrCQ5A5K6XH/yIwio/ZOt6Ox1662VLbt+CsTAbPNgY99c
	 ff2rbhRw/M9qJXvaHFj8uh3fkH3iwaK17kNuBZ3Pgy3cIhc67SKkUKaQZJmEENGES/LfF
	 wElsYt6Ql4wt/WJuuyRfhZZu3dDypKyyKicxcZrfPEA9oBlP2XH9sxCqzvhRuWsc7IkZJ
	 lZkUhmn/DuZ+sV5cRobHzT/aGKNU8KA5a45B57kS0TyxCBAAmLGKqqOdTEn/czgyKnqK6
	 acC2N+4q2kG89GdcvsczA9C2fKXVamq8xTaqmKRHBXQ/g7/VB6wttz/DssZZZuIIV8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796359313;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:From:To:Cc:References:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=xFxUE3x34AP7QEKpQ8PyKh7iQiyD/+cewVaxUZe82fI=;
	b=dVnMKmaeb32+2mXAbm0YTsvFpArqb2RxkcMvJ/Ts4Mss6A0Lb/Z/IupPowJCTHtvZf6y
	 QSE46vx7y48tb+0bba6PmfRJ86Ekkfo6cGMBt7lpOYqvJ+Nvmil2c+IkPegekqIi5a4ao
	 hR+XgzUSM4Wh0j/BUxraRnegyxNml/BPuxoQqDrBomu7UEyoI0UG/6m/inKoDrsyspSRs
	 CU4KhdrovhUZrKY4aOpR6zeUPSLZVluJqTqrb/rZKtc8vTn2Fv3voRDLxH9huD4P6u6YS
	 YkGi6Vwbk+Fxp+H21UUUUHAKxNTNk6NYv4jnH1F4jXCbzwpR23TG3pS3EL/tkHwub7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.com;
	spf=pass smtp.mailfrom=gmx.com;
	dkim=pass header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=jVhUzD9s;
	arc=none smtp.remote-ip=212.227.17.21
Received: from mout.gmx.net (mout.gmx.net [212.227.17.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73C9A606A32D
	for <linux-btrfs@vger.kernel.org>; Fri,  4 Dec 2026 04:41:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73C9A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=jVhUzD9s
DKIM2-Signature:  i=1; m=1; t=1796359310;
 mf=PHF1d2VucnVvLmJ0cmZzQGdteC5jb20+;
 rt=PGxpbnV4LWJ0cmZzQHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.com;
 s=s31663417:rsa-sha256:PZKpkuqX903trcyFa7+dRSPVr0I4
   zX2yhARopbQkZ8yTEfLAc2N9T6rl5schd7wvoqQpKi/vV8vsQcEMPcHF1+EB3m5lHu1gFMh2E82
   2QaoFwAA5Xw6xYZ6A0iq+KDSC3U3KVWlbB0/DsWS2RurWbVL2CeBlvKRaoIrYJY6ScBDxmM//9X
   g9pP56yTr422intJV1IhrUa8V7GL+xtk9FD1UpkfAXSrc3EI6l7gaMkjLyxgqqBfcrN2DswR84s
   1uSoZ7u3P7TBFUtTMoAwVGBnMuNNlf6amvKWOLEbETL+Q9S6osz7F1eCTPH1ok7hZEYu7FhtRLt
   2xEmoU9lqDfZ9A==;
Message-Instance:  m=1;
 h=sha256:
   1Xcp7CHpye+p1yFOPDE1Zda8bMvaqb4NpzG5ybETxRE=:
   ltZu65i+b5gZbLJenKJMPKGMyI/W00dqYVI7nhVkYgM=,
  sha512:
   GF3Fd3XJIBb5a48QaFucLKJqtQgKlqTfhzeFU7sy2GRzr8yrAi77/x2dHHqxK0yNcFDMjq0hiWWFTY59cpJIRQ==:
   EOHsbQoCMjl+1OzXzLaaMnqHCPTIubZnfhQhwdWGm6tUDBRhXNb4Tsx4fJJ5Ef+icwKxsZbFaXwtEu/Y2KX5CQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.com;
	s=s31663417; t=1796359297; x=1796964097; i=quwenruo.btrfs@gmx.com;
	bh=xFxUE3x34AP7QEKpQ8PyKh7iQiyD/+cewVaxUZe82fI=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:From:To:
	 Cc:References:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 cc:content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=jVhUzD9sshtwFVjZzQ9yj7fy+t8p5cdmdC48IaGjWT8/bSG7RAztaMlhzbMYFTti
	 GydzSYt4fFIpSgiqVgJhyHyCBz9LbKjdMQ274k61CszHShzuXS84YMFTOgIzmppXB
	 KuY6dV4pz0XtVFDOpc99nXG7/pE8UF7y6+hWRy4j/mw+/uawzgU+FfVJdmfBm5YXW
	 qd1u5OO2LZLYQ1MzxVS77rCQRInHsmn/Joy84nZ1rEvcW3oGyg7gE8PwJmTOrFd0t
	 wvc7OUdku4lrVRXwpvBp423RsRW+KGtJ96NQvFZh9WhunqZuF7n4I1CKUO9b1Vzlx
	 IFmNa3vCJ9YzraiBQg==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.174]) with ESMTPSA (Nemesis) id 1MAwbp-1xkerJ30sj-00FhuC; Fri, 04
 Dec 2026 05:41:37 +0100
Message-ID: <58ce9987-ef00-4913-b054-d1981914f810@gmx.com>
Date: Fri, 4 Dec 2026 15:11:32 +1030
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
From: Qu Wenruo <quwenruo.btrfs@gmx.com>
To: Boris Burkov <boris@bur.io>, linux-btrfs@vger.kernel.org,
 kernel-team@fb.com
Cc: Shakeel Butt <shakeel.butt@linux.dev>, Kiryl Shutsemau <kas@kernel.org>,
 Harry Yoo <harry@kernel.org>
References: <d70e510bb641c14e48c55a48cf4df518818bd03a.1796340717.git.boris@bur.io>
 <ca6817e0-c8a3-4567-a787-4b0f434e2a34@gmx.com>
Content-Language: en-US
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
In-Reply-To: <ca6817e0-c8a3-4567-a787-4b0f434e2a34@gmx.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:nQxRI76iPcbO3o6KlgGCI/bAKBss7ZXzuMsWqyoCL1dzl3Ov4Qo
 6aW6tjiOJa18dRGXGJogAXHWhn/+dRMzXte/7eJH0jndfoitG66o9aYE1+jh5OTHdwL+QEV
 VlNImZuL1SsfiQ0nGubbRbFOZJiyW39GYNp9ZInWgp0D+XH8Ug8SG/Y1v0JjwYJ6Slx0oYi
 SAZWc56p0sUn09B4sRn+g==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:W+q2wBUfTqQ=;59lGIUVbV8ewasnzmFFIc0grYSj
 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
 xlxNuTPOhDwIhmPjpBEX1Ax5



=E5=9C=A8 2026/12/4 10:30, Qu Wenruo =E5=86=99=E9=81=93:
>=20
>=20
> =E5=9C=A8 2026/12/4 10:06, Boris Burkov =E5=86=99=E9=81=93:
>> The recent patch
>> b2ba99cf6f7b ("btrfs: use kvmalloc() for b-tree split_item()")
>>
>> improved the behavior of the split_item() allocation for allocations of
>> order >=3D 4. However, we have observed that it seems to regress the
>> allocations of order 2 that are more typical for btrfs with 4k page
>> size, 16k nodesize and crc32c checksums (split_item gets called from
>> btrfs_del_csums only currently)
>>
>> I believe that this is caused by kvmalloc having a path for failing
>> allocations (regardless of order) when fatal_signal_pending() is true o=
n
>> the task as checked by vm_area_alloc_pages():
>>
>> if (!(gfp & __GFP_NOFAIL) && fatal_signal_pending(current))
>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 break;
>=20
> I agree with the analyze. Indeed this can lead to vmalloc failure=20
> unexpectedly, and this NOFAIL flag is the only way to address it so far.
>=20
>>
>> reached by the following callchain:
>> kvmalloc(item_size, GFP_NOFS)
>> =C2=A0=C2=A0 __kvmalloc_node_noprof()
>> =C2=A0=C2=A0=C2=A0=C2=A0 __do_kmalloc_node()
>> =C2=A0=C2=A0=C2=A0=C2=A0 __vmalloc_node_range_noprof()
>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 __vmalloc_area_node()
>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 vm_area_alloc_pages()
>>
>> This results in the same signature of an ENOMEM abort observed in the
>> original patch:
>>
>> BTRFS: error (device dm-3 state A) in btrfs_del_csums:1053: errno=3D-12=
=20
>> Out of memory
>> Link: https://lore.kernel.org/linux-=20
>> btrfs/2ab022c5c7e07345a9fc91915836cbd4ab2d25ef.1788819456.git.wqu@suse.=
com/
>=20
> But I believe it's better to provide your own call trace.
>=20
> The original call trace is from a workqueue, which should not got any=20
> signal IIRC.
>=20
> Otherwise looks good to me.
>=20
> Reviewed-by: Qu Wenruo <wqu@suse.com>
>=20
> Thanks,
> Qu
>=20
>>
>> I believe we could attempt to also fix this by having a mempool for thi=
s
>> csum deletion temporary item buffer, but save that for a follow-up sinc=
e
>> this is a narrow fix for an immediate problem.

BTW, there can be a better solution, without extra memory allocation.
(The real memory cost can even be handled by on-stack memory)

The main point of memory usage in split_item() is a typical memory swap:


Old leaf:

            /=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D-=
=2D-------------------------\
           /                     \                           \
       |Item X|                  |<- Part A ->|<-- Part B --->|

New leaf:
          /=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D-----------\
         /                                       \           \
       |Item X|Item X + 1|       |<-- Part B --->|<- Part A ->|
                   \             /               /
                    \=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D---------------/

So the real work is to swap memory with the eb's page based layout.

We only need a small buffer, e.g. 16 bytes for each part, then can do=20
the swap buffer by buffer.

The cost is the extra eb accesses, as we no longer do a large copy, but=20
tons of small copies.

There may be some extra corner cases, but I'll explore this solution to=20
completely get rid of the memory allocation.

Thanks,
Qu

>>
>> Fixes: b2ba99cf6f7b ("btrfs: use kvmalloc() for b-tree split_item()")
>> Signed-off-by: Boris Burkov <boris@bur.io>
>> ---
>> =C2=A0 fs/btrfs/ctree.c | 2 +-
>> =C2=A0 1 file changed, 1 insertion(+), 1 deletion(-)
>>
>> diff --git a/fs/btrfs/ctree.c b/fs/btrfs/ctree.c
>> index a70860bfd109..b05fc297ebea 100644
>> --- a/fs/btrfs/ctree.c
>> +++ b/fs/btrfs/ctree.c
>> @@ -3943,7 +3943,7 @@ static noinline int split_item(struct=20
>> btrfs_trans_handle *trans,
>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 orig_offset =3D btrfs_item_offset(leaf, =
path->slots[0]);
>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 item_size =3D btrfs_item_size(leaf, path=
->slots[0]);
>> -=C2=A0=C2=A0=C2=A0 buf =3D kvmalloc(item_size, GFP_NOFS);
>> +=C2=A0=C2=A0=C2=A0 buf =3D kvmalloc(item_size, GFP_NOFS | __GFP_NOFAIL=
);
>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if (!buf)
>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 return -ENOMEM;
>=20

