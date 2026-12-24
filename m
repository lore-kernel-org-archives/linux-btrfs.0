Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798155773;
	b=utLmVcr7/dHG2l4EA1QQrKcojgPPfwEpr5RUjqRhbp2gCN0+aQnyeiMlET1ORWyTvSyw
	 VJav3m35suVXn367BTZiucWneH6W4OK0QLw0BeDzhhBd+UTV8/cX0EqjEMHCDbkmkEgR2
	 B3qwdIeBZS9shxY14xoyuL3PMGgc2+bWcbgmX49rzV9m2i+9lNIIXURQsYYMfj1VH8Qpv
	 bd7nt68fns9AguRauYq+Ut2/ZdqyewONpbtls1/rIiAmUE9k27+D/JMwmJglECqMrF8am
	 8+foC6VHuV2EMnoOW/20ReNe8mu2D0XaqX6I+62XgH7T6vdaSlwVDGxKtpYiZaJPR8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798155773;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=o1SRv073kz2CipQS94LAWNU4CoKv6z6kTpyD4qedtyI=;
	b=USSWK2Z2vGkk/LuF4d9E3DF3oHZ9qJtcODIiC/TOQkPsEXM3wCJfPu0+EotEScubsymu
	 Xo1rcZGcqZTfCbA7EIvQPD2jfAOTG/ncvlwscQ8UcBqGEqmHR9Q5S0+oWYyi6fTF2++1S
	 FZNGOl6YW3W5UU6yux4nm4E+jhrgbOSfFafqv7CCWF+rKji/CARAMxzrfxu95hZ2Sj6P7
	 oI1Qf87nL1rKhoHbkdZjaE4K2ZVd3lX0b62E7N9trJhHC6kUG/yi7/wobQdiu7c/fwkhE
	 A5beneyiVGnP6yBLGNXS9ihNC2CfUbU3E3og9eiPFfiYWVAW3WbGyihml0Ugtsn5gOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.com;
	spf=pass smtp.mailfrom=gmx.com;
	dkim=pass header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=QIJL5lkS;
	arc=none smtp.remote-ip=212.227.15.19
Received: from mout.gmx.net (mout.gmx.net [212.227.15.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 296FD606A31F
	for <linux-btrfs@vger.kernel.org>; Thu, 24 Dec 2026 23:42:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 296FD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=QIJL5lkS
DKIM2-Signature:  i=1; m=1; t=1798155770;
 mf=PHF1d2VucnVvLmJ0cmZzQGdteC5jb20+;
 rt=PGxpbnV4LWJ0cmZzQHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.com;
 s=s31663417:rsa-sha256:F2kTuqyVgyeFJZJwLn2SqMlhBXjM
   dUO2LFrgvQ1uHR8dIHqAy7qrIbXR2qlzvQ2VrvEsLQW+a+jGfb6Sb1aFG+k3258VWm7WhfxjDMy
   7XDjob/GqSH9C/XT6+nx/P29jTQe3LOYbiwH4qIzHxdOpXs/+PjFPDAk5njr+CFKMe1ezJMnzGl
   HCOB0bpl6f/M3YJuaCFZw/q/Cb13jAylbMFLrobX1ogbKU3H9nv7VNRE+bMomDcjxXRsAOn2R/D
   0Y7HC49MmqMge3UX2OApzuhBLLxju/PwzfzURcB/uuZCwTL6t5h+NfMfndhjpm2ZYWoSPm2XpJj
   rWKgs4CUQU2HJQ==;
Message-Instance:  m=1;
 h=sha256:
   G+GiXSoxTKazZonIeESjNPYn7ER1S7PxLJPX9umO0r8=:
   cgSRF1tN3Y9yD/OiIehYhaj7U7vt6UuGliOB00ajidI=,
  sha512:
   o6R4sXTWWsuaIxUFKwI1M9xmryHqwzDsrImlU4v2ocjP8mZ6pGxVytBOaaimomJg4eKeGbjOXajPksSQ9fSVfg==:
   YIBEr7wRaJkv2whtuAybPonZcjwKOl02qXHyfNLhYLP4EQfQfwAMHOlYbQPrRTE0Th9tKLXFkddhilHufih4mQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.com;
	s=s31663417; t=1798155765; x=1798760565; i=quwenruo.btrfs@gmx.com;
	bh=o1SRv073kz2CipQS94LAWNU4CoKv6z6kTpyD4qedtyI=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=QIJL5lkSAVEkShL7reG+xDEB+coo4yWpcq1jVRKXo5v8lykHNBWqn4ZMlNFxhi0a
	 3nczWV0hza8ABB0ODWkNDhCKycA4NTykdpfvXKtkkrwOOLBobaQBRdIhAe7jx9LTd
	 x8cW0PWk7OQeQcqLRyhmpo7I77Ha6njQQQrzO91/jIrxZZWPOcYBjI7SwC9B6l9uH
	 VDJirs4Z4QEtjEYIs9Io9CrXlCDqqkOC52JrLdXWOMWlnOnt7lJOremI3XTuR/LC6
	 XS6+E9XYo5DUh8P1CSSy9vLry4YnSHd2jLwJHnpeF2L6xakmeYHkE2dhq7E9k2chQ
	 sS+mqGhEov0cxoOgyw==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.184]) with ESMTPSA (Nemesis) id 1MaJ3n-1xskOP031h-00Ypp4; Fri, 25
 Dec 2026 00:42:45 +0100
Message-ID: <19419b07-74cd-4434-b86d-ea1208938c32@gmx.com>
Date: Fri, 25 Dec 2026 10:12:38 +1030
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
To: Torstein Eide <torsteine+linux@gmail.com>, David Sterba
 <dsterba@suse.com>, Chris Mason <mason@kernel.org>
Cc: Qu Wenruo <wqu@suse.com>, Christoph Berliner <caberliner@gmail.com>,
 linux-btrfs@vger.kernel.org
References: <20261224-btrfs-raid56-replace-parity-v3-0-0eb557702f85@gmail.com>
 <20261224-btrfs-raid56-replace-parity-v3-2-0eb557702f85@gmail.com>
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
In-Reply-To: <20261224-btrfs-raid56-replace-parity-v3-2-0eb557702f85@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:/wzesSgDY8l+vEXyfLORP3ASwEIp5lvzVKLndANqFgZcZrD1qcY
 3fMYwjzHOPMMGX8hib7mrLe7EmID3Wlw3sUpwn4n5T4QA5ShFNIC2Czcyo31XFMCQ44zaRd
 AfeXTzC2bR/A4n1eU4G+bGA1zyLPJS3yDZVsvCOf5FARDJS4CRnZ8WznXPb3zz3HnE4d39H
 6J98b3+EhWcwbSwBH+Kbg==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:uYn7B1YEky8=;X4hS4/vNpsYalNwKcao8RWj8ho2
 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
 LmrJzeOcjXPXupKpT4k6XKUZGx3Q==



=E5=9C=A8 2026/12/25 00:03, Torstein Eide =E5=86=99=E9=81=93:
> From: Christoph Berliner <caberliner@gmail.com>
>=20
> [PROBLEM]
> At the end of a RAID56 dev-replace, a write can use old content of the
> source device. P/Q then do not match the target.
>=20
> This comes from reading the code. It was not seen in a test.

Then I think you should not use [BUG][CAUSE][FIX] sections.

Leave that for a complex bug or something you can hit with a simple=20
reproducer.

>=20
> [CAUSE]
> Content of the source can outlive the switch to the target:
>=20
> - A write that was mapped before the switch can run after a newer write.

I think this one is real.

> - Cached rbios have the content of the source, also for sectors that wer=
e
>    not copied.

But I didn't see this problematic.

Let's forget RAID56 metadata in the first place, it's highly discouraged=
=20
in the first place.

Then it's only NODATASUM can be problematic. For data covered by=20
datasum, the cache should be good.

Thanks,
Qu

>=20
> [FIX]
> Wait for all bios before the switch, and drop the rbio cache after it.
>=20
> Fixes: 5d3edd8f44aa ("Btrfs, replace: enable dev-replace for raid56")
> Signed-off-by: Christoph Berliner <caberliner@gmail.com>
> [ Torstein: split from one patch, dropped a NULL check, new commit messa=
ge ]
> Signed-off-by: Torstein Eide <torsteine+linux@gmail.com>
> ---
>   fs/btrfs/dev-replace.c | 17 +++++++++++++++--
>   fs/btrfs/raid56.c      |  3 ++-
>   fs/btrfs/raid56.h      |  1 +
>   3 files changed, 18 insertions(+), 3 deletions(-)
>=20
> diff --git a/fs/btrfs/dev-replace.c b/fs/btrfs/dev-replace.c
> index 0a69d279a02a..500a27b5de87 100644
> --- a/fs/btrfs/dev-replace.c
> +++ b/fs/btrfs/dev-replace.c
> @@ -21,6 +21,7 @@
>   #include "block-group.h"
>   #include "fs.h"
>   #include "accessors.h"
> +#include "raid56.h"
>   #include "scrub.h"
>  =20
>   /*
> @@ -914,6 +915,14 @@ static int btrfs_dev_replace_finishing(struct btrfs=
_fs_info *fs_info,
>   		}
>   	}
>  =20
> +	/*
> +	 * Drain all bios before switching to the target device. Otherwise a
> +	 * RAID56 write mapped before the switch could run after a write mappe=
d
> +	 * after it, read old data from the source device, and write that data
> +	 * to the target device.
> +	 */
> +	btrfs_rm_dev_replace_blocked(fs_info);
> +
>   	down_write(&dev_replace->rwsem);
>   	dev_replace->replace_state =3D
>   		scrub_ret ? BTRFS_IOCTL_DEV_REPLACE_STATE_CANCELED
> @@ -945,7 +954,6 @@ static int btrfs_dev_replace_finishing(struct btrfs_=
fs_info *fs_info,
>   		up_write(&dev_replace->rwsem);
>   		mutex_unlock(&fs_info->chunk_mutex);
>   		mutex_unlock(&fs_devices->device_list_mutex);
> -		btrfs_rm_dev_replace_blocked(fs_info);
>   		if (tgt_device)
>   			btrfs_destroy_dev_replace_tgtdev(tgt_device, true);
>   		/* The source stays a member; re-allow freezing it. */
> @@ -981,7 +989,12 @@ static int btrfs_dev_replace_finishing(struct btrfs=
_fs_info *fs_info,
>  =20
>   	dev_replace->replace_task =3D NULL;
>   	up_write(&dev_replace->rwsem);
> -	btrfs_rm_dev_replace_blocked(fs_info);
> +
> +	/*
> +	 * The cached RAID56 stripes have the content of the source device, al=
so
> +	 * for the sectors which were not copied.
> +	 */
> +	btrfs_clear_rbio_cache(fs_info);

Thus I think the rbio cache clearing can be a little overkilled here.

>  =20
>   	btrfs_rm_dev_replace_remove_srcdev(src_device);
>  =20
> diff --git a/fs/btrfs/raid56.c b/fs/btrfs/raid56.c
> index 2d8874a5e879..1ecf859b45d0 100644
> --- a/fs/btrfs/raid56.c
> +++ b/fs/btrfs/raid56.c
> @@ -467,7 +467,7 @@ static void remove_rbio_from_cache(struct btrfs_raid=
_bio *rbio)
>   /*
>    * remove everything in the cache
>    */
> -static void btrfs_clear_rbio_cache(struct btrfs_fs_info *info)
> +void btrfs_clear_rbio_cache(struct btrfs_fs_info *info)
>   {
>   	struct btrfs_stripe_hash_table *table;
>   	struct btrfs_raid_bio *rbio;
> @@ -479,6 +479,7 @@ static void btrfs_clear_rbio_cache(struct btrfs_fs_i=
nfo *info)
>   		rbio =3D list_first_entry(&table->stripe_cache,
>   					struct btrfs_raid_bio, stripe_cache);
>   		__remove_rbio_from_cache(rbio);
> +		cond_resched_lock(&table->cache_lock);
>   	}
>   	spin_unlock(&table->cache_lock);
>   }
> diff --git a/fs/btrfs/raid56.h b/fs/btrfs/raid56.h
> index c86ffd655360..2509344bd123 100644
> --- a/fs/btrfs/raid56.h
> +++ b/fs/btrfs/raid56.h
> @@ -282,6 +282,7 @@ void raid56_parity_cache_data_folios(struct btrfs_ra=
id_bio *rbio,
>   				     void *vaddr, u64 data_logical);
>  =20
>   int btrfs_alloc_stripe_hash_table(struct btrfs_fs_info *info);
> +void btrfs_clear_rbio_cache(struct btrfs_fs_info *info);
>   void btrfs_free_stripe_hash_table(struct btrfs_fs_info *info);
>  =20
>   #endif
>=20

