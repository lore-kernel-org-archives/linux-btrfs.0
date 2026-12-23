Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798065033;
	b=NJ8ZfLlfal/LQHSlmDMMDFXQoqIw+5qKCInqtitjQintkMURjlzn2JQg8kZc+1+E/ljs
	 5mn7aKevNlRjdAJ1+Hu+VsTj030Bhb/l/U6jdY72kyVqOwRZfmWmrfil/ZnbwG/F9Lqd7
	 388fh2JDjoyB9fpyFE/JktfF3u9XQncPxys+iS/9+9pIR5Mikam79fDiMPQesiSRy5lr6
	 84EH9fQvcRWTig4AwsDMIngcHDbw8clcmIyn8n9ZbnjzTtRpCOhh6KYiSSJTFOxe+DGTT
	 PqgCHrDpcT1PjK8lGEgBJA4p8Y8JF1XWGkHtb3NGbCJWKT3rIVM9+tZHwwaqLApjANA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798065033;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=3nKqA6EqAvsfsyeVPUHkWylcBe2F8qWkrVRlc1sC9LA=;
	b=wFFu/lGTWHk7yPmSV8heStTd2QSR1wtMBUTtEo7YphbbCVZWqCpI9pJ2Aa9m+jLfZ13A
	 twYA0gO4W1YWApM9at2r3meuY1EuShaeYC1bNTACa8AU1bHBGTJuVn8C/Dijbr/WeEs7g
	 Avo+WzIdJsmJGIhlHhe8hQqiWYXDuPz4FwzvVcOMEEz/V2totSvv+pAzmAlNHBwjDoV46
	 Ro8TWxPlkJGopOIYf4ZaifoTs2AsjkMt94AUH2oZ70LxxFzcAn9ALWeKr5fZ6claMyX6u
	 iDwEb4Ve1zeN7G97qLETAAbunvI36Rm5+6Kc9196AdBwe6lV446soqsIVN31P5yLqOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.com;
	spf=pass smtp.mailfrom=gmx.com;
	dkim=pass header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=F3M4sLdE;
	arc=none smtp.remote-ip=212.227.17.22
Received: from mout.gmx.net (mout.gmx.net [212.227.17.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90B98606A31A
	for <linux-btrfs@vger.kernel.org>; Wed, 23 Dec 2026 22:30:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90B98606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=F3M4sLdE
DKIM2-Signature:  i=1; m=1; t=1798065030;
 mf=PHF1d2VucnVvLmJ0cmZzQGdteC5jb20+;
 rt=PGxpbnV4LWJ0cmZzQHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.com;
 s=s31663417:rsa-sha256:Hqw7wvF8yO39WcfwS95XtZ+23Bqy
   LKjtrFcCIoiYAlEVshLV/X6plLCMT4QskvUDDlyhzJOLc2w+XL0f5SI/9V8qOY0FeKmHAQH7vXh
   mHtS+VWe9FV6RBbyRZyKEOTLCIsvzJmbeImV7JZD6yG5cEP8kEg1Z2R/Qw9+NQTRNZ8ecb4TfOa
   uipr3gSfaPqS9PP/85CUvEeOeK9m5+4QStIvJBZpUu6Wk8pDCLJa4c07Z9zlshAcK8fv+an8bRd
   KO6YDr37cGWmLr/tK7M27TMXcvB9B78Qi2oKZkl2HKkgfAE9ldAlmhe+JnjOUJnF+Hz21QWrwVq
   W/+TKOv655PK6A==;
Message-Instance:  m=1;
 h=sha256:
   QdycCR5hBFDPy4JdSf0P2w3aSeRjS74s/5tQBdF9cx0=:
   KWP9FSXXVKL2gaP5tQSeCejSAhTkQ+ULTby6oOMNsfQ=,
  sha512:
   opJTFQ4P4poZ99Yz9R9GphLqPBgVFF5lgzqooc9zpRluyvYJNLH9Ou/m1ZIAkBqDN63Z+MbNMxPmyaTAZMOZCQ==:
   UvdnI4hXnyQFwr60ozuQMZu+yasddYrPMhAidhs0mjoOkYWVoPRpa7ZjXg/ViXYl7SZAyckivGx2qBBvM/r9ng==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.com;
	s=s31663417; t=1798065019; x=1798669819; i=quwenruo.btrfs@gmx.com;
	bh=3nKqA6EqAvsfsyeVPUHkWylcBe2F8qWkrVRlc1sC9LA=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=F3M4sLdECklElyrVXMZk0RVFfJbca2tVam+H5VFfrmYx585zUyT/II6zb4ykKqF3
	 RWDS3YHFSDTN4gRnuRbR53k6RCjkr+ZDU/1xa0YI1w0zTaG7zi1Wg1lU24UzInoQE
	 23OOZrl6LIfRYGYXD48IOLquddJPy3MHvyp2LTvQhRJ0Yvabbax3ECyG1TijyZ1U4
	 PCNeyz9LMI/AU8YBFAfTjnRH+D3HcZPPXILhpDm3IPK1E+kk2SfDXsviwmQC2jb2/
	 1AO43AKNxuVsuYuuVtOOqZl5OgmIU0Ik3X1NGNVMdCmEhqDq3RlnlHX0t3//axmK/
	 y8wKyOwRbK5ZqMB6xA==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.174]) with ESMTPSA (Nemesis) id 1Mv2xU-1yXMW93fLU-011n8q; Wed, 23
 Dec 2026 23:30:18 +0100
Message-ID: <fc700a8b-5d0a-4f27-bbb1-46f7115045ac@gmx.com>
Date: Thu, 24 Dec 2026 09:00:14 +1030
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
Subject: Re: [PATCH v2] btrfs: dev-replace: only advance the cursor after a
 complete chunk
To: Christoph Berliner <caberliner@gmail.com>, linux-btrfs@vger.kernel.org,
 Johannes Thumshirn <johannes.thumshirn@wdc.com>
Cc: Qu Wenruo <wqu@suse.com>, David Sterba <dsterba@suse.com>,
 Chris Mason <mason@kernel.org>, Filipe Manana <fdmanana@kernel.org>
References: <20261223080100.362002-1-caberliner@gmail.com>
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
In-Reply-To: <20261223080100.362002-1-caberliner@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:tf+KU6hkb9K2eAJ0dAeaoOVfL++0dxlniZG8P7OYL6YEIp4S8/8
 upQ0KZHVB/4/M07afdnP52V0OD0PUw6u+jHvFrszXD2RCbf5ay9GL87b3SkqQQs/LU5IhZD
 cBEHiMyyqYQ0WMUbZcQMz1kciLTXI6/gkLXg6m/4zLkbSYh1++Rze32ItJLh+GQ99LPXgY9
 VYC1OO618/RBhsKHcyb1Q==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:oLC1VdYpvAc=;LFjl3iy4b7N9tjw7t/gwiWocTJX
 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



=E5=9C=A8 2026/12/23 18:52, Christoph Berliner =E5=86=99=E9=81=93:
> If a running replace is interrupted by a remount to read-only,
> scrub_chunk() returns -ECANCELED in the middle of a chunk. But
> scrub_enumerate_chunks() still sets cursor_left to cursor_right, which i=
s
> the end of that chunk.
>=20
> If a transaction is committed after that, this cursor is written to the
> replace item. The resumed replace then starts at the next chunk and
> finishes without any error, but the rest of the interrupted chunk is
> missing on the new device.
>=20
> This can be reproduced with the following script:
>=20
>    #!/bin/bash
>    # Needs root and about 1G of free space in the current directory.
>    mnt=3D$(mktemp -d)
>    for i in 1 2 3; do
>          truncate -s 6G img$i
>          dev[$i]=3D$(losetup -f --show img$i)
>    done
>=20
>    mkfs.btrfs -q -f -d raid1 -m raid1 ${dev[1]} ${dev[2]}
>    # With async discard the unused block groups are not deleted right aw=
ay.
>    mount -o nodiscard ${dev[1]} $mnt
>    dd if=3D/dev/urandom of=3D$mnt/data bs=3D1M count=3D300 status=3Dnone
>    sync
>    fallocate -l 3G $mnt/prealloc
>    sync
>=20
>    # Slow down the replace, and interrupt it in the middle of the data.
>    speed=3D/sys/fs/btrfs/$(findmnt -no UUID $mnt)/devinfo/2/scrub_speed_=
max
>    echo 10M > $speed
>    btrfs replace start -B -f 2 ${dev[3]} $mnt &
>    sleep 3
>=20
>    # The remount deletes the now unused block groups, stops the replace =
and
>    # then commits the transaction.
>    rm $mnt/prealloc
>    mount -o remount,ro $mnt
>    wait
>    echo 0 > $speed
>    umount $mnt
>=20
>    # Resume the replace, wait for it and check the result.
>    mount ${dev[1]} $mnt
>    btrfs replace status $mnt
>    btrfs scrub start -B $mnt
>=20
>    umount $mnt
>    losetup -d ${dev[@]}
>    rm img[123]
>    rmdir $mnt
>=20
> Without the fix, the scrub at the end finds csum errors for about 270 Mi=
B
> on the new device, which is everything after the first 30 MiB copied bef=
ore
> the interruption.
>=20
> Fix it by moving cursor_left only if scrub_chunk() returned 0, so that t=
he
> resumed replace copies the whole chunk again. The update stays before
> btrfs_dec_block_group_ro(), as it has to be since commit 1a1a8b732c7e
> ("Btrfs: fix race setting block group back to RW mode during device
> replace").
>=20
> Fixes: 1a1a8b732c7e ("Btrfs: fix race setting block group back to RW mod=
e during device replace")
> Signed-off-by: Christoph Berliner <caberliner@gmail.com>
> ---
> Changelog:
> v2:
> - Rework the commit message
> - Replace the test results with a script to reproduce the bug
>=20
> Zoned devices are not covered, a resumed replace seems to skip block gro=
ups
> there for another reason.

It looks like the zoned dev resume is broken.

Zoned dev-replace relies on the BLOCK_GROUP_FLAG_TO_COPY flag to=20
determine if a bg needs to be replaced. Without that flag the bg will be=
=20
completely skipped.

But that flag is only set for all block groups on that device during=20
mark_block_group_to_copy(), which is not called on=20
btrfs_resume_dev_replace_async().

So if dev-replace is paused on zoned devices (e.g. remount RO, then=20
umount), the next mount will skip all remaining bgs, which looks like a=20
much bigger problem.
And it's reproduced by my agent too.

For non-zoned part, this looks fine to me.

Reviewed-by: Qu Wenruo <wqu@suse.com>

But I'm not an expert on zoned device, so adding Johannes on this just=20
to be sure.

Thanks,
Qu

>=20
> v1: https://lore.kernel.org/linux-btrfs/20261222094754.244112-1-caberlin=
er@gmail.com/
> fstests: https://lore.kernel.org/fstests/20261223080000.362001-1-caberli=
ner@gmail.com/
>=20
>   fs/btrfs/scrub.c | 14 ++++++++++----
>   1 file changed, 10 insertions(+), 4 deletions(-)
>=20
> diff --git a/fs/btrfs/scrub.c b/fs/btrfs/scrub.c
> index 1a721623813..e70e5b4be2b 100644
> --- a/fs/btrfs/scrub.c
> +++ b/fs/btrfs/scrub.c
> @@ -2946,10 +2946,16 @@ int scrub_enumerate_chunks(struct scrub_ctx *sct=
x,
>   						      cache, found_key.offset))
>   			ro_set =3D 0;
>  =20
> -		down_write(&dev_replace->rwsem);
> -		dev_replace->cursor_left =3D dev_replace->cursor_right;
> -		dev_replace->item_needs_writeback =3D true;
> -		up_write(&dev_replace->rwsem);
> +		/*
> +		 * If the copy got interrupted, keep the cursor at the start of
> +		 * this chunk, so that a resumed replace copies all of it.
> +		 */
> +		if (!ret) {
> +			down_write(&dev_replace->rwsem);
> +			dev_replace->cursor_left =3D dev_replace->cursor_right;
> +			dev_replace->item_needs_writeback =3D true;
> +			up_write(&dev_replace->rwsem);
> +		}
>  =20
>   		if (ro_set)
>   			btrfs_dec_block_group_ro(cache);
>=20
> base-commit: fbedd949320b4a18845522c7d594abe4f3c7e80f

