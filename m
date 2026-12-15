Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797365102;
	b=yL77IKdzRPcftY5jS+gKxJ+QzNjM+FiU4bWj4US//LI4NBodwt/c/lyQzifh5XNd70vs
	 +154+f9rKTZx5E3vs+4eEOYc22+4P66vHuJdBqDx3BBgiG9iFvMXD78hZaeRfF26RmjII
	 okZ7rgx+sLcqmXQzAtlml/6Pi5rgpIlUp9hHaCyJhdyIeXGeaD4a5Bvhu3sIK18iXuReb
	 Y1QN0jIkJnycF3b6euPvXdZUX4t7Pycxk06RIq8hoSf2ipJoUR3mWaWcIbSb5cWG7cGw7
	 jHrR3uSk2LDyQEBImDAX6AjPBMCy4G0xLD2nniyQTFk3dlyinVm5d4zqaYTWMF3+cvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797365102;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=Mxdw3aVMkwWXNjgcBXS19xFLcTZfQtG9xOJClIxksT4=;
	b=HsLXsn8hjKX59xAAhCjEXpM89HzgOP2WvSC/M8knFzRFCu74ooXfWbDyNGVBr5M/Arkv
	 DC0UrmEudqfdrup+qr8Kr8Wa5MS39iPM0sxc6qB6Ej4z5dIRpSPXqfSgMC+c9TDhqlKEU
	 YsaG3Uu/0RpndiTn0Rtxc5Q+sElfOlp3LEyW9j5S402jRyOT9cAtttlCXiB5Q2JdSst20
	 q4urKSSFkXUHuU9rlYqW8QQMf6xqpz2Hl+k85p2tR6571dWkBiiTvIoTlqwFk1JdpXiTy
	 0MNWFulldhrKjbe1Ag/J1fEiw4Z9iK2FIkKMBDtUVj6Q8EiB046vgwLqg850MoSqZZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.com;
	spf=pass smtp.mailfrom=gmx.com;
	dkim=pass header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b="X9N2l2+/";
	arc=none smtp.remote-ip=212.227.15.18
Received: from mout.gmx.net (mout.gmx.net [212.227.15.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CF0F606A31D
	for <linux-btrfs@vger.kernel.org>; Tue, 15 Dec 2026 20:05:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CF0F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=X9N2l2+/
DKIM2-Signature:  i=1; m=1; t=1797365099;
 mf=PHF1d2VucnVvLmJ0cmZzQGdteC5jb20+;
 rt=PGxpbnV4LWJ0cmZzQHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.com;
 s=s31663417:rsa-sha256:OeCevmtIWqCz88GDbRROY/E4QJMX
   wej2SBWB6rGUYBNio2svFU114Y7H6ACBwxvw50egzGu4nzAOs+zc3JmOp3nY2Op4kgoZOelwzpJ
   yvA4dq9WgF28qdNUhvw8gyTpE1MOvdKrbZ1NZkkJRVKZHnDoG+PNlty+8Qyomr0Uv7J8yAY2Pw6
   Ik7BWyRU41blHe4VJyRo6wrO3/81wo8M8utbOQdPRfTxzGP/e4llpy8joIcqeQB7++1ZLNcWLEi
   lQCYiFzyBgP8nFWOJVFVPl9xLnZG2R/vOMXm7UGmtkhLO3ElTbV7sTZs0OUQYn2JQSiheWnuiwN
   alF5LRRCtiKSFA==;
Message-Instance:  m=1;
 h=sha256:
   OupBYrGue+ezW3efpoT1X49K7+yesHj6GE51Tq/7FHc=:
   wdJxD1PMQOyJz8RRcyV7yNI+xqRnIN3uGxBljnhQWfA=,
  sha512:
   se4+GlNdGN9IFsZrbYjlL0jg168346O0qZ6EYf/tJT9CAByGxd9KX+J4NfgTxCl9rtIAjeMxl3UsNAaP+FUueA==:
   XObDiPStzWR38Tx/qMSqhfeVjuSM42xgw0CiLu5uqdnrj+wMi9pn9vBr1MJYo9JwV9cSR/9PzcKBELwDGWDLpw==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.com;
	s=s31663417; t=1797365099; x=1797969899; i=quwenruo.btrfs@gmx.com;
	bh=Mxdw3aVMkwWXNjgcBXS19xFLcTZfQtG9xOJClIxksT4=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=X9N2l2+/2KYluL9h3hOZXU5RjW7l3v87r1gS3AqyYG//DJK3YW2yH+IpvWin/nsW
	 5khKr3EEDQqf5gNrSqkaSndJfugTuKiY7hX+6wn3c5zemd5OFIJsDc1ia5oHA089X
	 YqoB/RuP3zYolJPod82f10WxQCPeavFi7kUCzW1IdtvjeBBPvMse2zmYP2SdTDCSR
	 vRIyGBH0uOYIWiP7wFBY6MnlnQkeVKO4rKeJVqnU6kC0Bx/fijO5Afh7KJXVpvExc
	 OY10U87aBe42QG5OXIflJR9Al9ybMpbryK7AvqrptSDrsa+E0lCct1ZopM5YoOdDE
	 yF4H+aI0P4zVjqZCTw==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx004
 [212.227.17.184]) with ESMTPSA (Nemesis) id 1MjjCL-1y6K491aPL-00bebV; Tue, 15
 Dec 2026 21:04:58 +0100
Message-ID: <1d55ee66-2f2a-4ab2-b74f-233cc51b86da@gmx.com>
Date: Wed, 16 Dec 2026 06:34:56 +1030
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
Subject: Re: [PATCH v2 1/3] btrfs: force full fsync when prealloc replace
 fails midway
To: Filipe Manana <fdmanana@kernel.org>, Qu Wenruo <wqu@suse.com>
Cc: linux-btrfs@vger.kernel.org
References: <cover.1797307802.git.wqu@suse.com>
 <fb9bec57a9910ecf924b17c4483836b2b6b8a40a.1797307802.git.wqu@suse.com>
 <CAL3q7H7A9dJXn6xcvgT5F-ugpdqr8FWdZ0-Wp+FNtukpydNWAQ@mail.gmail.com>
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
In-Reply-To: <CAL3q7H7A9dJXn6xcvgT5F-ugpdqr8FWdZ0-Wp+FNtukpydNWAQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:nrDVxGBiHxIkmZISmxwPn1c7HDKWPl34eMCsBmLV+kEDiWLjpOl
 jsss1oFtPCUHSLoI4XVG7oH2a9Hz9lQxY0Npms8xNhE8wDqZSLJ+bWl5OpToKb/CP4P3Ddh
 n5/nWR1hpymdk+8TkZ02IGSTkqe8aUjTfYqGcnv1NHwYHXhgqHQDxxatWVJDITMIAQlbUK7
 IPdIm1CgYzsusDbPsa0Dg==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:PEe+Lv4QVAg=;eGh5mDvY61mqTNivfII8Z2sPuH/
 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
 tfucW184Ph/AEXTFK1vN8tlokv/cxmqKi1ocA==



=E5=9C=A8 2026/12/16 02:45, Filipe Manana =E5=86=99=E9=81=93:
> On Tue, Dec 15, 2026 at 4:12=E2=80=AFAM Qu Wenruo <wqu@suse.com> wrote:
>>
>> [BUG]
>> btrfs_replace_file_extents() can split the replacement across several
>> transactions, when btrfs_drop_extents() runs out of the temporary block
>> reserve for a fragmented range.
>>
>> For fallocate zero range, any regular extents will also be replaced by
>> prealloc ones.
>>
>> If anything fails after the first transaction already replaced part of
>> the range, no extent map is added for the new prealloc extent, and a
>> fast fsync logs nothing for that part of the range:
>>
>>    fallocate(FALLOC_FL_ZERO_RANGE)
>>    \-btrfs_zero_range()
>>      \-btrfs_prealloc_file_range()
>>        \-insert_prealloc_file_extent()
>>          \-btrfs_replace_file_extents()
>>            |-btrfs_drop_extents()
>>            | Failfast rsv exhausted, returns -ENOSPC.
>>            | The extent maps of the whole range are dropped, and part o=
f
>>            | the old regular extents are dropped.
>>            |
>>            |-btrfs_insert_replace_extent()
>>            | The new prealloc extent is inserted for the dropped part,
>>            | but still no extent map for it.
>>            |
>>            |-btrfs_end_transaction()
>>            \-btrfs_start_transaction()
>>              Failed, e.g. -ENOSPC.
>>
>>    fsync (before the transaction commits)
>>    \-btrfs_sync_file()
>>      \-btrfs_log_dentry_safe()
>>        \-btrfs_log_inode_parent()
>>          \-btrfs_log_inode()
>>            \-btrfs_log_changed_extents()
>>              Fast fsync only logs file extents from the modified extent
>>              maps, but there is none for the replaced range, so neither
>>              the new prealloc extent nor the dropped extents are logged=
.
>>
>> After a power failure and log replay, the range shows the old data agai=
n.
>=20
> In practice it's not that bad, since the fallocate fails, a user is
> unlikely to want to persist partial results.
> Nevertheless it's better to set the full sync on the inode.
>=20
>>
>> [CAUSE]
>> Only after insert_prealloc_file_extent() succeeded,
>> btrfs_prealloc_file_range() adds the new extent map.
>>
>> So for a partial success case, no new extent map is inserted, thus late=
r
>> fsync() won't catch the new preallocated file extent.
>>
>> [FIX]
>> Force a full fsync if insert_prealloc_file_extent() failed, like the
>> extent map allocation failure path already does, so that the next fsync
>> copies all file extent items of the inode from the subvolume tree.
>>
>> Fixes: 8fccebfa534c ("btrfs: fix metadata reservation for fallocate tha=
t leads to transaction aborts")
>> Link: https://sashiko.dev/#/bug/linux-8a4f92b4-daf7-4f57-8369-8e6ef3236=
52f
>=20
> Wrong link? That link points to problems in the backref code, which is
> unrelated to the code this patch touches.

My bad, too many opened tabs for different bugs.

The correct one is:

https://sashiko.dev/#/bug/linux-3b2510df-0748-4de9-8049-49dcb2d9c001

Will update both patches.

>=20
>> Signed-off-by: Qu Wenruo <wqu@suse.com>
>> ---
>>   fs/btrfs/inode.c | 6 ++++++
>>   1 file changed, 6 insertions(+)
>>
>> diff --git a/fs/btrfs/inode.c b/fs/btrfs/inode.c
>> index 9f75a0bef4e4..6f3d3e528205 100644
>> --- a/fs/btrfs/inode.c
>> +++ b/fs/btrfs/inode.c
>> @@ -9289,6 +9289,12 @@ int btrfs_prealloc_file_range(struct inode *inod=
e, int mode,
>>                  btrfs_dec_block_group_reservations(fs_info, ins.object=
id);
>>                  if (IS_ERR(trans)) {
>>                          ret =3D PTR_ERR(trans);
>> +                       /*
>> +                        * Part of the range may have been replaced in =
a previous
>> +                        * transaction, with its extent maps dropped an=
d no new
>=20
> I think you mean in the current transaction, not in previous
> transactions (already committed, so nothing for the fsync to do).

Sorry, I mean previous trans handle, which may or may not be in the same=
=20
transaction.

But you're right, if the previous trans handle is committed, then the=20
replaced extent is already on-disk and nothing to worry.

Will use your suggestion in that case.

Thanks,
Qu

> With that fixed plus the Link tag:
>=20
> Reviewed-by: Filipe Manana <fdmanana@suse.com>
>=20
> Thanks.
>=20
>=20
>=20
>> +                        * one added, which a fast fsync would miss.
>> +                        */
>> +                       btrfs_set_inode_full_sync(BTRFS_I(inode));
>>                          btrfs_free_reserved_extent(fs_info, ins.object=
id,
>>                                                     ins.offset, false);
>>                          break;
>> --
>> 2.56.1
>>
>>
>=20

