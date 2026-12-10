Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796935898;
	b=zB33IJW/zI24ofQXDEBenezjaoZkMOWb0oixeUmO3feU4ndKGppvBqJgFcSSAicfof1R
	 gDboG2uyF+1onmFAC+OBS05FiWrmQ4enpsML7NpTTrVZA2FkhbWlYMkSew5u6u3YhQxz7
	 mFlUdMoWpK6ERREL+V1X/gV9Q5706JjZLI6MuUsj9ywmSdILD0+Zn0Rh7ZoWQZeNy79ki
	 vAAZPm+1LDwRngCZ+n5kSxqW8lXF4iaD/ERfDf8+/4+kBzkUaVC3UHe8OGr79m/IY513R
	 YYSZ4GENHLYloqxY/IKtwyXw0dUyGkFvLFx5bvbpiYa5hMJ1Q0JqOtcxaj5YhjO8+kQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796935898;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=j74ReZr4xapbadWkXA86dGezX/whEEP0HuByQnspFk0=;
	b=KYumYkhXlJupNYKXULe/5KQZI++BynqtZ/3RkZmj4cDPdOpRTj2FrVJiZ58rj1HiX2an
	 H4s4F83KbzaVRWzFI3nQGvLnYQt9MUj5US4aht1+uafYLW6QD7uj0QLdfhTXfg3ZE5KYH
	 HGowSr9+FwnpAwXYKIMpd9OpZM2gCjcBMdiAaDBHtwqvnHvo6+mlSGLpSxPnbIktI8DAV
	 F2AoHjLEbLL3ESobaJiZKeUZRt821txGQfMrq6Sf0cOI3L9IWlmn7s3whBqOf8hmmo9w2
	 ifJUSDnmgbtcwyO0wCjgGmvoWrxAI+Abx1Qs7gFoZHLzeem3oL7C0t8gwI3avn2Q2lQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.com;
	spf=pass smtp.mailfrom=gmx.com;
	dkim=pass header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=g2Ofr6ip;
	arc=none smtp.remote-ip=212.227.17.22
Received: from mout.gmx.net (mout.gmx.net [212.227.17.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E375A606A31A
	for <linux-btrfs@vger.kernel.org>; Thu, 10 Dec 2026 20:51:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E375A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=g2Ofr6ip
DKIM2-Signature:  i=1; m=1; t=1796935894;
 mf=PHF1d2VucnVvLmJ0cmZzQGdteC5jb20+;
 rt=PGxpbnV4LWJ0cmZzQHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.com;
 s=s31663417:rsa-sha256:oK7AyzR4ok7u/bXSqiLGUDDEtsja
   aK8/SHRukVym845B6+XeWZL7V+0+9YnqczdYP2B8oXnnvS7TpWD5tUoJ6/DfDCufZMuLPt5wPJl
   d67HYyAsFYs+CIbQaMcTcrUurhFmx4AfXU2OkD1NzZr/31kQBM+WEsik6kUGZL3tLub8UHMj5Gu
   A92lsm3guNg7YnepMVQcRIEG9ucJ9ZQsscgRslXOeZGr6WJK6fnGO0rRhUkqHvPrDngDTyG3G41
   XiZUz39a7lboNHU0cZtRWjIUZPKVymoHMnRRoC/bjoaDSdUnxSbKqC1OgzvgWey1MgTTMiT+yFG
   8PkeOhE0Vh4dAQ==;
Message-Instance:  m=1;
 h=sha256:
   mL08LeZnvlGi97kjskjDMC0xNRIoM/xScNZNovNNqA8=:
   Ha+6wFrrCt/7LcdWcbODYLGRCCuQtlbri3Cr740MtqM=,
  sha512:
   0k3cx7x36T2dXKjUpPV1MhQe/kFu5Q7EoZbYFINlFZpJAa+tUs1HEJ1RMsoIBV3OT5lP+r3ZzEhZX7a9liMguQ==:
   H6OONa9xGKpby6QVjwIPyvCTzOC3dJvqpsglYvrlmX2i/ZP/FqBTQPNLh3TDhyw2MjCdFoLeqEPc7zlnbub+YQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.com;
	s=s31663417; t=1796935894; x=1797540694; i=quwenruo.btrfs@gmx.com;
	bh=j74ReZr4xapbadWkXA86dGezX/whEEP0HuByQnspFk0=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=g2Ofr6ipW+iSSWWHFrSH5C4+uxOSo2Jsy6DdjTuB6NATB4HTkmBlOTN8RafO/8NJ
	 3ugXCmFaWHj7VW4Nswq2C7ZZS3e0auCemc1QF86kQ8Jm7mkehbIuT3Lv3sYxvlIM7
	 37ahdx6O7NHuRhjo5NdV+5GTWY4OCXQBbESmJ/6Y/NTMd63vVfxTaRdXc8hTGUBQr
	 asupvA/YsReMQIrY6vNeHlAGWyriFaIeL82rKHNC30HBGQodz2plCYwPSg9AOryyV
	 gdPoaDmPaUAlL2XsLiCBfFKQhCPVY2uvQ2jtEHygD0dXNhFJL2NxBqauviE+1jPfk
	 JP/S8uhRkG09pNOvBQ==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx105
 [212.227.17.174]) with ESMTPSA (Nemesis) id 1MJmGP-1xqxeG2B4r-00MPpV; Thu, 10
 Dec 2026 21:51:34 +0100
Message-ID: <a3c54064-236d-44f6-beda-77eff6a55729@gmx.com>
Date: Fri, 11 Dec 2026 07:21:30 +1030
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
Subject: Re: [PATCH v6 2/2] btrfs: remove device in a single transaction
To: Boris Burkov <boris@bur.io>, Qu Wenruo <wqu@suse.com>,
 linux-btrfs@vger.kernel.org
References: <cover.1796883795.git.wqu@suse.com>
 <ccdcfc3919e6fbd56a0ab78601539a9b05a55872.1796883795.git.wqu@suse.com>
 <87mrqdxbro.fsf@bur.io>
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
In-Reply-To: <87mrqdxbro.fsf@bur.io>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:x73FPlOzSjqAnkcEraYf4qXkJ7LRLAk/QlWGSQdBOytGQRqGt6X
 nxOa0q3yyl7fLcpBluYHy9RS+kAficLn1GCFO937EAJXFxgj2zpBHKoazABltc8F1N4PiVY
 sY9j6aPcNR8eXjL0uZoKJjJ5fFMIkARgzKerhmCidDMQsrqQlftB9mpUdIjWXuq8xvOJE7Y
 mlNqb6BAdoM8/5RZPeY/w==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:H/4gXzJ3V9I=;nlR4epo3sN6RRnrN4vwxs7Jk6Cg
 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
 dcUA3doHPLUwRL1UgFG6RRer+F8f+RWY4



=E5=9C=A8 2026/12/11 04:23, Boris Burkov =E5=86=99=E9=81=93:
> Qu Wenruo <wqu@suse.com> writes:
[...]
>> And this is the only reason why tree-checker has to accept 0 sized
>> device item.
>=20
> It looks good to me, but I am nervous about this change overall, and am
> not sure about the risk vs reward.
>=20
> This motivation seems thin to me, for such a change which has run into
> scary bugs. The pros of carrying on as I see them:
> - you have already run through those bugs so now we are wiser
> - it is "nice" to remove a sort of unexpected device size 0 state
>=20
> Is the tree checker accepting 0 sized devices that big a deal?

No, in fact we can not easily remove such acceptance of 0 sized device=20
from tree-checker, as it's still possible for older kernel to get this.


> Does this unification of shrink-undoing buy us something else?

No.

Your concern is completely correct, or such seemingly small patch won't=20
require v6 to just pass sashiko.

>=20
>>
>> To fix the window, let btrfs_shrink_device() skip the final device upda=
te
>> transaction, which is what writes the 0 total_bytes.  And let the calle=
r,
>> btrfs_rm_device() to do the device update and dev item removal in one
>> transaction.
>>
>> There are some extra changes to support it:
>>
>> - Add two undo_* parameters to btrfs_shrink_device()
>>    The new parameters, @undo_old_size and @undo_free_chunk_space_diff a=
re
>>    utilized for the caller to revert the shrink if something went wrong=
.
>>
>>    And only btrfs_rm_device() will pass those two parameters.
>>
>> - Do extra revert inside btrfs_rm_device()
>>    If the shrink to zero succeeded but later we failed to start a
>>    transaction, we need to revert the device to the old size.
>>
>=20
> I don't *really* want to "regress" this fancy undo behavior, but
> generally don't we handle undoing broken intermediate states by just
> using a transaction and aborting it on a failure in an invalid
> intermediate state? There are many places where we could build
> arbitrarily fancy in-memory undos and don't, I guess is my point.
>=20
> If you want the shrink + remove to be disk atomic why not put them in
> one txn? The relocation is done in many transactions? Then maybe we
> could put the final remove work in the final shrink transaction? I
> suppose that would require ugly wiring of the final transaction out to
> the removing caller context?

In that case, we are just pushing all the complex code from=20
btrfs_rm_device() into btrfs_shrink_device().

The end result is the same, just skip the undo part from btrfs_rm_device()=
.

>=20
> just my 2c.
>=20
>>
>> @@ -4269,18 +4295,7 @@ int write_all_supers(struct btrfs_trans_handle *=
trans)
>>   		return -EIO;
>>   	}
>>  =20
>> -	total_errors =3D 0;
>> -	list_for_each_entry(dev, head, dev_list) {
>> -		if (unlikely(!dev->bdev))
>> -			continue;
>> -		if (!test_bit(BTRFS_DEV_STATE_IN_FS_METADATA, &dev->dev_state) ||
>> -		    !test_bit(BTRFS_DEV_STATE_WRITEABLE, &dev->dev_state))
>> -			continue;
>> -
>> -		ret =3D wait_dev_supers(dev, max_mirrors);
>> -		if (unlikely(ret))
>> -			total_errors++;
>> -	}
>>
>=20
> I think it would be reasonable to just lift this up above the
> if (total_errors > max_errors) check and handle total_errors with max()
> or something like that? Just to make it clear that we should wait on dev
> supers no matter what after writing them all.

And this part is only required to handle the to-be-removed device.
We do not even need to bother such wait with device_list_mutex held case=
=20
for the old behavior.

With everything said, I agree this is not worthy.
If my first two attempts can pass Sashiko, it may be small enough to be=20
worthy, but it needs version 6, all extra handling to address race with=20
fsync(), it's no longer worthy.

I'll drop this patch, and only push the first patch as a bug fix.

Thanks,
Qu



