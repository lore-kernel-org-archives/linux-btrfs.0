Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798177258;
	b=WwowIWaQe65jdiLrS89E12ZJA2lxbwM87Qs+Hqec8v84PFMYskvEekPd8sULliAUFox5
	 VUpJw3L5Q37zHdmXC03laZ7CxddZo8rVp2Sqv5Pv4SbjT9q3/2EwcZr+a2ChlwT/CjFkt
	 yF+cwflv/JAB7cmjnRdg3Ox+oAzAs/bXRho5HIxigC7eFkhRHs3RXQoVYedCw0KTOEfD1
	 Y/LmWAqhmLb5gHvj++SmA7JlHoKPZUyg/2MEGuuL4rTtpzzHnz9mQc3P/W5Ac9zT76dpT
	 GPQUFpy4gXq5iEcy/zk93EcobsnqvCsdrIYnM5TE8sR06MjOZS3KTPat7jshmyVxT/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798177258;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=0VOUbt1fYFE5nGZDoS7Ey9r6we6XUY8eChtx/RlNjGw=;
	b=Z2KEWRgmzjwrbK9lzuncprVzwB1k08FubipL8mstFfxj8PaEi5Q3CBVDqX1ztYJarmZQ
	 hz7i8UYyok9lm4RBDL0N+8otMWfPpjH9dIGUFLJAov+81c3C+skpY0Vee4vZAkfecJvgN
	 boNBEQVnzRsL9FsIWeAdtHo2mJ+2fQLkg6FMkr+jr1x3E2S/IrSCo1AKCENRcaquY4bl/
	 OG7lbFijkjJJHBfvcdpjrNxMTjezN00yNWipjgMYEISMvHdbMHbA+VoMzGW2tqJyfl3sM
	 kMgq6ZGubh3xGw22YpqDwiarPgzlUYZO655TVoC9uqvIW3YbNLvU8yF8QBEF8oDiuCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.com;
	spf=pass smtp.mailfrom=gmx.com;
	dkim=pass header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b="Tlc2Zg/u";
	arc=none smtp.remote-ip=212.227.17.20
Received: from mout.gmx.net (mout.gmx.net [212.227.17.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28CA3606A31A
	for <linux-btrfs@vger.kernel.org>; Fri, 25 Dec 2026 05:40:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28CA3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=Tlc2Zg/u
DKIM2-Signature:  i=1; m=1; t=1798177255;
 mf=PHF1d2VucnVvLmJ0cmZzQGdteC5jb20+;
 rt=PGxpbnV4LWJ0cmZzQHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.com;
 s=s31663417:rsa-sha256:oOu/D8KJYK8YJPzT+f5SX8kLPZ18
   Sf7UG6JnUHlELjEUkQyMDa+WKCvC584npvJmkuciFJMW+sY6FjsrnqSf3M/ovi34jlA9IvEROZX
   IX3ufJjYD5VQWLwfUUeLMTA023vP775Pd+Iwj5/uNptgIhLkl2JWhqr3XlLro/9AXD/n1FAhvCP
   jOpytaWF48sPjACtS6VpOntGb6hZNmOTkKl/7Kwda3qe7qf/GPahSYj5oPSb+ofz7zhvB2hXKwc
   pFEvF/Rl1FcdMypXGehylVbsoG9vPVW6ftvILs2qkOce4XcMXNffFmesPi88W8x8Nt57K+SAcKg
   mFxMl4Kak7SojQ==;
Message-Instance:  m=1;
 h=sha256:
   3pCSPu/nZ9U4Ac3UQk5WWyKg3wX0TeC4H5LExak6lUA=:
   eFM8IyQGBoPmCVjE+4itFDlkDKgrm7hDqRfyWQg8sO0=,
  sha512:
   q4jVsEXJ+4z8al4K8HUHQ0vwr+olfQiXrnACB2OF+LahBHX+ZfnZC54OudePCK+lBaeQs3O+T9nfkmakSPsUoA==:
   TOJ3U52rkvl8HUFZtnBAe3UMAaBl7lpWJdQ5cwbdkH1qHn/Rn7o90472VvhqhRSjOBjLY7M8eKkG8ZbhMpyPSQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.com;
	s=s31663417; t=1798177253; x=1798782053; i=quwenruo.btrfs@gmx.com;
	bh=0VOUbt1fYFE5nGZDoS7Ey9r6we6XUY8eChtx/RlNjGw=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=Tlc2Zg/uqDoQNoWqBkRonN2qvjr0Ednmna29LaDcMvolnUxq5r21IHyP+I4K9ecb
	 /nHF7lMxC9Qo15nnbi7BeHACXpFzaDV3NkULrRZc3/qMHHeqkS0jJIRFmU8+Vq1tn
	 tZ3u6I7h8WSQpnOOd7zP2hE4LuXrEYGKOT4qtyTFo7jFgJNgOeEGpE0Id+hKIrmbs
	 lsOAtkgKdHQkJQfG6fGglbXgrR6v2+vYhxb3Aj6gBDWmCEmT+9/Fy2O8GFmXKesE9
	 lKc7Lp+BlTcON+64/WBzexTEYUT25/lXsxZBLrl6NtdjY8iRXqN6usKMZ4QRewV35
	 cjZ9K8hPwv6q+40BNw==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.174]) with ESMTPSA (Nemesis) id 1MjS54-1y4nXD0c4Q-00cvsF; Fri, 25
 Dec 2026 06:40:53 +0100
Message-ID: <58b1eccb-e846-4249-9997-8d6e98374503@gmx.com>
Date: Fri, 25 Dec 2026 16:10:49 +1030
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
Subject: Re: [PATCH v3 2/5] btrfs: dev-replace: drain bios and drop the rbio
 cache at the switch
To: torsteine+linux@gmail.com
Cc: Qu Wenruo <wqu@suse.com>, David Sterba <dsterba@suse.com>,
 Christoph Berliner <caberliner@gmail.com>, linux-btrfs@vger.kernel.org,
 Chris Mason <mason@kernel.org>
References: <20261224-btrfs-raid56-replace-parity-v3-0-0eb557702f85@gmail.com>
 <20261224-btrfs-raid56-replace-parity-v3-2-0eb557702f85@gmail.com>
 <19419b07-74cd-4434-b86d-ea1208938c32@gmx.com>
 <ae7192a5-e717-4b57-8700-9267c8f3790d@gmail.com>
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
In-Reply-To: <ae7192a5-e717-4b57-8700-9267c8f3790d@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:DQn7w4OK81fLh97AQsLV3QjMvbJVSJAid5jgBBbB4ZaTAWbnsCt
 XwYLud0aVQW5qrbzLki7A86KwqAU/8HaDnRAGo3DeSADfFpI+Ro0pMz6hlFp04lFypXOWuk
 JBR1H87jgQAkoe+tvmD+rabpZLvVja8M1075XmleF63jvzr5k666f0TpmuZSi3zSeN3RlxP
 0FHTsqA7XDF5tL3KAY4zA==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:53yiYPXdI3w=;KrvB0ggvhUH5eyxACTqyh7WPSRj
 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
 6I8T1q



=E5=9C=A8 2026/12/25 15:39, Torstein Eide =E5=86=99=E9=81=93:
> Den 25.12.2026 00:42, skrev Qu Wenruo:
>>
>>
>> =E5=9C=A8 2026/12/25 00:03, Torstein Eide =E5=86=99=E9=81=93:
>>> From: Christoph Berliner <caberliner@gmail.com>
>>>
>>> [PROBLEM]
>>> At the end of a RAID56 dev-replace, a write can use old content of the
>>> source device. P/Q then do not match the target.
>>>
>>> This comes from reading the code. It was not seen in a test.
>>
>> Then I think you should not use [BUG][CAUSE][FIX] sections.
>>
>> Leave that for a complex bug or something you can hit with a simple=20
>> reproducer.
>>
>>>
>>> [CAUSE]
>>> Content of the source can outlive the switch to the target:
>>>
>>> - A write that was mapped before the switch can run after a newer writ=
e.
>>
>> I think this one is real.
>>
>>> - Cached rbios have the content of the source, also for sectors that=
=20
>>> were
>>> =C2=A0=C2=A0 not copied.
>>
>> But I didn't see this problematic.
>=20
>> Let's forget RAID56 metadata in the first place, it's highly=20
>> discouraged in the first place.
>>
>> Then it's only NODATASUM can be problematic. For data covered by=20
>> datasum, the cache should be good.
>=20
> In my testing, a new file with csums is also lost without the cache clea=
r:
> the read fails with EIO, and on my v4 branch if only the=20
> btrfs_clear_rbio_cache() call is removed. With the call the file is good=
.
>=20
> The stale data in the cache is from a deleted file, so there is no csum=
=20
> to check it with.
>=20
> Values are from the script below. Stripe 1 is on the replaced device:
>=20
>  =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0 disk=C2=A0=C2=A0=C2=A0 rbio cache
>  =C2=A0=C2=A0=C2=A0 data stripe 0=C2=A0=C2=A0 devA=C2=A0 0xff=C2=A0=C2=
=A0=C2=A0 0xff=C2=A0=C2=A0=C2=A0 <- both files deleted, so
>  =C2=A0=C2=A0=C2=A0 data stripe 1=C2=A0=C2=A0 devB=C2=A0 0xff=C2=A0=C2=
=A0=C2=A0 0xff=C2=A0=C2=A0=C2=A0 <- replace skips this full=20
> stripe
>  =C2=A0=C2=A0=C2=A0 parity=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0 devC=C2=A0 0x00
>=20
> After the replace, write 0x5d to data stripe 0. The RMW takes data
> stripe 1 from the cache:
>=20
>  =C2=A0=C2=A0=C2=A0 data stripe 0=C2=A0=C2=A0 devA=C2=A0 0x5d=C2=A0=C2=
=A0=C2=A0 0x5d
>  =C2=A0=C2=A0=C2=A0 data stripe 1=C2=A0=C2=A0 devT=C2=A0 0x00=C2=A0=C2=
=A0=C2=A0 0xff=C2=A0=C2=A0=C2=A0 <- devT never got 0xff
>  =C2=A0=C2=A0=C2=A0 parity=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0 devC=C2=A0 0xa2=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0 <- 0x5d ^ 0xff, should be 0x5d

Right, this mismatch with cache is indeed going to cause problem.

Thanks,
Qu

>=20
> Then devA is missing, rebuilding:
>=20
>  =C2=A0=C2=A0=C2=A0 data stripe 0=C2=A0=C2=A0 devA=C2=A0 0xa2=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 <- 0xa2 ^ 0x00, =
csum error
>=20
>  =C2=A0 #!/bin/bash
>  =C2=A0 # $1-$3: RAID5, $4: replace target, all blank
>  =C2=A0 wr() { xfs_io -f -c "pwrite -q -S $2 0 $3" -c fsync /mnt/$1; }
>=20
>  =C2=A0 mkfs.btrfs -q -f -d raid5 -m raid1 $1 $2 $3
>  =C2=A0 mount $1 /mnt
>  =C2=A0 wr keep 0x11 128k=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 # fi=
ll one full stripe
>  =C2=A0 wr old0 0xff 64k=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 # dat=
a stripe 0, on $1
>  =C2=A0 wr old1 0xff 64k=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 # dat=
a stripe 1, on $2
>  =C2=A0 sync
>  =C2=A0 rm /mnt/old*
>  =C2=A0 sync
>  =C2=A0 btrfs replace start -B $2 $4 /mnt
>  =C2=A0 wr new 0x5d 64k=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 # data=
 stripe 0
>  =C2=A0 umount /mnt
>  =C2=A0 wipefs -q -a $1
>  =C2=A0 btrfs device scan --forget
>  =C2=A0 btrfs device scan > /dev/null
>  =C2=A0 mount -o degraded,ro $4 /mnt
>  =C2=A0 od -t x1 /mnt/new
>=20
> So I would keep it.
>=20
> Torstein
>>
>> Thanks,
>> Qu
>>
>>>
>>> [FIX]
>>> Wait for all bios before the switch, and drop the rbio cache after it.
>>>
>>> Fixes: 5d3edd8f44aa ("Btrfs, replace: enable dev-replace for raid56")
>>> Signed-off-by: Christoph Berliner <caberliner@gmail.com>
>>> [ Torstein: split from one patch, dropped a NULL check, new commit=20
>>> message ]
>>> Signed-off-by: Torstein Eide <torsteine+linux@gmail.com>
>>> ---
>>> =C2=A0 fs/btrfs/dev-replace.c | 17 +++++++++++++++--
>>> =C2=A0 fs/btrfs/raid56.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0 3 ++-
>>> =C2=A0 fs/btrfs/raid56.h=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0 1 +
>>> =C2=A0 3 files changed, 18 insertions(+), 3 deletions(-)
>>>
>>> diff --git a/fs/btrfs/dev-replace.c b/fs/btrfs/dev-replace.c
>>> index 0a69d279a02a..500a27b5de87 100644
>>> --- a/fs/btrfs/dev-replace.c
>>> +++ b/fs/btrfs/dev-replace.c
>>> @@ -21,6 +21,7 @@
>>> =C2=A0 #include "block-group.h"
>>> =C2=A0 #include "fs.h"
>>> =C2=A0 #include "accessors.h"
>>> +#include "raid56.h"
>>> =C2=A0 #include "scrub.h"
>>> =C2=A0 /*
>>> @@ -914,6 +915,14 @@ static int btrfs_dev_replace_finishing(struct=20
>>> btrfs_fs_info *fs_info,
>>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 }
>>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 }
>>> +=C2=A0=C2=A0=C2=A0 /*
>>> +=C2=A0=C2=A0=C2=A0=C2=A0 * Drain all bios before switching to the tar=
get device.=20
>>> Otherwise a
>>> +=C2=A0=C2=A0=C2=A0=C2=A0 * RAID56 write mapped before the switch coul=
d run after a write=20
>>> mapped
>>> +=C2=A0=C2=A0=C2=A0=C2=A0 * after it, read old data from the source de=
vice, and write=20
>>> that data
>>> +=C2=A0=C2=A0=C2=A0=C2=A0 * to the target device.
>>> +=C2=A0=C2=A0=C2=A0=C2=A0 */
>>> +=C2=A0=C2=A0=C2=A0 btrfs_rm_dev_replace_blocked(fs_info);
>>> +
>>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 down_write(&dev_replace->rwsem);
>>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 dev_replace->replace_state =3D
>>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 scrub_ret ? BTR=
FS_IOCTL_DEV_REPLACE_STATE_CANCELED
>>> @@ -945,7 +954,6 @@ static int btrfs_dev_replace_finishing(struct=20
>>> btrfs_fs_info *fs_info,
>>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 up_write(&dev_r=
eplace->rwsem);
>>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 mutex_unlock(&f=
s_info->chunk_mutex);
>>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 mutex_unlock(&f=
s_devices->device_list_mutex);
>>> -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 btrfs_rm_dev_replace_block=
ed(fs_info);
>>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if (tgt_device)
>>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0 btrfs_destroy_dev_replace_tgtdev(tgt_device, true);
>>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 /* The source s=
tays a member; re-allow freezing it. */
>>> @@ -981,7 +989,12 @@ static int btrfs_dev_replace_finishing(struct=20
>>> btrfs_fs_info *fs_info,
>>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 dev_replace->replace_task =3D NULL;
>>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 up_write(&dev_replace->rwsem);
>>> -=C2=A0=C2=A0=C2=A0 btrfs_rm_dev_replace_blocked(fs_info);
>>> +
>>> +=C2=A0=C2=A0=C2=A0 /*
>>> +=C2=A0=C2=A0=C2=A0=C2=A0 * The cached RAID56 stripes have the content=
 of the source=20
>>> device, also
>>> +=C2=A0=C2=A0=C2=A0=C2=A0 * for the sectors which were not copied.
>>> +=C2=A0=C2=A0=C2=A0=C2=A0 */
>>> +=C2=A0=C2=A0=C2=A0 btrfs_clear_rbio_cache(fs_info);
>>
>> Thus I think the rbio cache clearing can be a little overkilled here.
>>
>>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 btrfs_rm_dev_replace_remove_srcdev(src_=
device);
>>> diff --git a/fs/btrfs/raid56.c b/fs/btrfs/raid56.c
>>> index 2d8874a5e879..1ecf859b45d0 100644
>>> --- a/fs/btrfs/raid56.c
>>> +++ b/fs/btrfs/raid56.c
>>> @@ -467,7 +467,7 @@ static void remove_rbio_from_cache(struct=20
>>> btrfs_raid_bio *rbio)
>>> =C2=A0 /*
>>> =C2=A0=C2=A0 * remove everything in the cache
>>> =C2=A0=C2=A0 */
>>> -static void btrfs_clear_rbio_cache(struct btrfs_fs_info *info)
>>> +void btrfs_clear_rbio_cache(struct btrfs_fs_info *info)
>>> =C2=A0 {
>>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 struct btrfs_stripe_hash_table *table;
>>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 struct btrfs_raid_bio *rbio;
>>> @@ -479,6 +479,7 @@ static void btrfs_clear_rbio_cache(struct=20
>>> btrfs_fs_info *info)
>>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 rbio =3D list_f=
irst_entry(&table->stripe_cache,
>>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 struct btrfs_rai=
d_bio, stripe_cache);
>>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 __remove_rbio_f=
rom_cache(rbio);
>>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 cond_resched_lock(&table->=
cache_lock);
>>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 }
>>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 spin_unlock(&table->cache_lock);
>>> =C2=A0 }
>>> diff --git a/fs/btrfs/raid56.h b/fs/btrfs/raid56.h
>>> index c86ffd655360..2509344bd123 100644
>>> --- a/fs/btrfs/raid56.h
>>> +++ b/fs/btrfs/raid56.h
>>> @@ -282,6 +282,7 @@ void raid56_parity_cache_data_folios(struct=20
>>> btrfs_raid_bio *rbio,
>>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 void *vadd=
r, u64 data_logical);
>>> =C2=A0 int btrfs_alloc_stripe_hash_table(struct btrfs_fs_info *info);
>>> +void btrfs_clear_rbio_cache(struct btrfs_fs_info *info);
>>> =C2=A0 void btrfs_free_stripe_hash_table(struct btrfs_fs_info *info);
>>> =C2=A0 #endif
>>>
>>
>=20

