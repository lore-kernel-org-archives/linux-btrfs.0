Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797364772;
	b=NNgoOLwz3pN5vRFowbBK6I1VfNpr6AzPuW2wN49HTPrQIycG+/D8ayVJiKVpF6kJaUBw
	 ELyLJbkg7M0MnX3b6rSYikEy3b9KmO6TNLSjMC4eYw3xpXKTrroGCv0N4P5rBNn/OVwXD
	 9PTmB5qTp0UNKANQiYKZ+GXFZGJJ3rcnPnvcsYiEk9OVH+a0vUA4fe7Io9no1tWa5PZcM
	 yGAyTF4K1Ek7YWcBjlav8sFUnyskPYB+tVauRfmWMCRdQljn+5raVRRiSfnNz+faCFnKY
	 R+K8AafEgsPNsOchCxanWRk08kpN8/DjJkJSuI2Ec2UIJ7A24VwMXHOQJyi8YweLGaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797364772;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=wqoDRV+BUJPkToxAtp/9YNVdRWq3K6rEPBdxkENA2Rk=;
	b=nBISHE8NRorgA2NbiSavk4yoKqd51dcJmE/9sPo123dq8dmq00lMfdIYrQ8TAzsblbKT
	 cLmQ9r80X+wSDRMi+QeISlktNzVt7acn+t34jx6ZJUIHXypXTh2BYcw4NADoS+91ncDi3
	 v9sn+DcxrBsUepo0bbdGVmCBiAmRLqCShs1FP50ovaM3G/gbZdUzJB1vaOnz6GA/PVHqB
	 CcTgBEKHiRoh2cdzyhhY1cZD6qYTz/wCHZemLCiIwhIIy5tJajEijeMggmzTAUMgP8mET
	 24odMdhdF+Gtfij4h8ThaFshGsEK0NSKSoBLM0SDD77eXMwUkL6h9/V4JU+I1hMguCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.com;
	spf=pass smtp.mailfrom=gmx.com;
	dkim=pass header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=VX94oHzx;
	arc=none smtp.remote-ip=212.227.15.18
Received: from mout.gmx.net (mout.gmx.net [212.227.15.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 179DF606A31D
	for <linux-btrfs@vger.kernel.org>; Tue, 15 Dec 2026 19:59:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 179DF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=VX94oHzx
DKIM2-Signature:  i=1; m=1; t=1797364769;
 mf=PHF1d2VucnVvLmJ0cmZzQGdteC5jb20+;
 rt=PGxpbnV4LWJ0cmZzQHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.com;
 s=s31663417:rsa-sha256:Z1ShVD/TItIcjjwY8Kk912oFwamC
   42zbsA1gWbfuYBUyECnHMnD/IoHwnS1QBFtj1clA5VDVJzqtUkrasg6dCjfblp0R1ntOg+3aLh/
   skXKRDZKeyBBHoTPJHruZS1FFUOa8wcbEk9OrgyuM9nnJ/5kc8JjRucAqtbsLC8KKBxZ1Kp97Yl
   iaR84+JELUl5BzZeB5mHqMAfor3G79xCPauTvd/frODxeyi4/JRIlgx4jG7D9fG2cromTOTSvHF
   z71PEvdsU0GPsHOxOJ2941i3uFDKp7RC3pZ9omYpqlTpL2ordPEnJuaMgVQ3LgadEVLWhY1sL57
   pJ+ANCemWDETgw==;
Message-Instance:  m=1;
 h=sha256:
   xkfY7ygHmBKqSCzqfKF8t9mf3jSPoZiQkhIw1/Lo3n4=:
   p4TRJzof8x3cK1AZWXCJeljmJerYS92iT36IIoHDP/M=,
  sha512:
   C0yGvB8OQQ2qE/wWdJUGRiIJbhtwIWdZVDufFdw/YvRCau410yZKsv7sJqE2oXzaDEdkJjeyoZA8lm0rHs2C/A==:
   n/sXo6WQyGAP/l5MCzJYllMQZ/u8daD1IH4/oVAJBOg7lNjqGyELnQeY3WFwIhSchIdwnzq4c9s1aVht+/LvxA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.com;
	s=s31663417; t=1797364762; x=1797969562; i=quwenruo.btrfs@gmx.com;
	bh=wqoDRV+BUJPkToxAtp/9YNVdRWq3K6rEPBdxkENA2Rk=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=VX94oHzxFHlB8+gZDjyL2IXTLosZWlBmPLmgE7x/WLwOcSMkNu6fe6ZRJIZJlArS
	 4H0D0+jes2LlgaNXUFP+7dGb97GjhVAU5T7QABsR2ecQkp7+P9Lg+8g6SV30dLgmA
	 gofFSXtmzLWJM2TNwfBze9HEdl9wC7N3hYCHqi32QQwlWrXb78YLbgaZRRCG9Cpgv
	 +EUmOIJ5DC6Xln1Zs4ury9B1D4u0VwgYtMGCOqvRgzRZqL5HZmUEmPgzNVW5E+RPB
	 JYkTk0C62YRIka6bMrfhkgjUTdGBbqqTdmvxIMYNSOuRmBSaMK069KN5aEDtmoNRr
	 +HUZpYH/xlb6gA8B2A==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.184]) with ESMTPSA (Nemesis) id 1N5mGH-1ySNFa3Dit-017Gjr; Tue, 15
 Dec 2026 20:59:22 +0100
Message-ID: <2dc4934a-101e-4253-bb16-81a25797806b@gmx.com>
Date: Wed, 16 Dec 2026 06:29:16 +1030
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
Subject: Re: [PATCH] btrfs: don't use a 4K optimal I/O size as the writeback
 bio size
To: Umut Ulas Aydin <uaydin@amazon.de>, linux-btrfs@vger.kernel.org
Cc: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>,
 Filipe Manana <fdmanana@suse.com>, Jan Kara <jack@suse.cz>,
 Qu Wenruo <wqu@suse.com>
References: <20261215190321.3915126-1-uaydin@amazon.de>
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
In-Reply-To: <20261215190321.3915126-1-uaydin@amazon.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:FWmJZjAxW1XS3fSujcRtbPvx37WtFZ6lNdlVqDZoIhtUKRG+nwF
 SmzIe+JuTgkxD3Az6MpA6sdDEPcuiIKYkiiEk8GV/ZRIIg44hUGnLcHWn3jVOGQrZPOyos2
 qET/OhfGNAIhVuOvRj7L2TkSDsGHQCIpiVFgRgdC2so20ZJseXVmP5OH4zT/KFA5y/EwT+f
 MOWtQTta74Kq7aBVgL71Q==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:7nHUwvGuBfk=;bZ65VGX4wfTc0rlQ1JspY6Dod0u
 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
 3O8IFXrjhH3INxz3cATs25+E



=E5=9C=A8 2026/12/16 05:33, Umut Ulas Aydin =E5=86=99=E9=81=93:
> btrfs_init_writeback_bio_size() sets the size at which writeback submits
> a data bio to the largest optimal I/O size of the devices, or to the
> maximum request size of a device that reports none. Some devices report
> their physical block size as the optimal I/O size. Amazon EBS volumes,
> for example, have 512 byte logical blocks and report an NVMe Namespace
> Optimal Write Size (NOWS) of 4K, so their optimal_io_size is 4096.

The original patch is hitting a problem of hoarding a super huge bio=20
before submitting, and the author has a reproduced environment, and that=
=20
device report a 64K optimal IO size.

So different devices seem to have different definition of what is "optimal=
".

>=20
> With a 4K writeback_bio_size, submit_one_block() submits a bio for every
> block. When writeback runs under a plug, as fsync does in
> start_ordered_ops(), the block layer merges them again. Writeback that
> isn't plugged sends every block to the device as its own request.
> sync_file_range(SYNC_FILE_RANGE_WRITE) is such a case, and PostgreSQL
> uses it to start the writeback of its WAL and data files early
> (wal_writer_flush_after, checkpoint_flush_after, backend_flush_after).
>=20
> Treat an optimal I/O size no larger than the sector size as no hint,
> and use the maximum request size, as for a device that reports none.
>=20
> On an 8 GiB gp3 EBS volume (optimal_io_size 4096, max_sectors_kb 256),
> arm64, 64 MiB of overwrites with fio into a 256 MiB file, data write
> requests counted with the block_rq_issue tracepoint:
>=20
>    64K writes, sync_file_range() after each:
>      before:  16368 requests of 4K,    230 writes/s
>      after:    1023 requests of 64K,  8062 writes/s
>=20
>    8K writes, sync_file_range() after every 8 (64K):
>      before:  16368 requests of 4K,   1840 writes/s
>      after:    1023 requests of 64K, 112219 writes/s
>=20
> The numbers are for a NOCOW file; a COW file gave the same requests and
> 230 vs 9570 writes/s. fsync and fdatasync were not affected, their data
> was written as 64K requests before and after.
>=20
> Fixes: d8d89ba2e556 ("btrfs: limit size of bios submitted from writeback=
")
> Signed-off-by: Umut Ulas Aydin <uaydin@amazon.de>
> ---
>   fs/btrfs/volumes.c | 12 ++++++++++--
>   1 file changed, 10 insertions(+), 2 deletions(-)
>=20
> diff --git a/fs/btrfs/volumes.c b/fs/btrfs/volumes.c
> index e7d3f7dd18a67..f0ab53da9490a 100644
> --- a/fs/btrfs/volumes.c
> +++ b/fs/btrfs/volumes.c
> @@ -8537,8 +8537,16 @@ int btrfs_init_writeback_bio_size(struct btrfs_fs=
_info *fs_info)
>   		if (!device->bdev || test_bit(BTRFS_DEV_STATE_MISSING, &device->dev_=
state))
>   			continue;
>   		queue =3D bdev_get_queue(device->bdev);
> -		io_opt =3D queue_io_opt(queue) ? :
> -				queue_max_sectors(queue) << SECTOR_SHIFT;
> +		io_opt =3D queue_io_opt(queue);
> +		/*
> +		 * Some devices report their physical block size as the
> +		 * optimal I/O size. That is not a useful bio size: writeback
> +		 * that isn't plugged would send every block to the device as
> +		 * a separate request. Use the maximum request size then, as
> +		 * when no hint is given.
> +		 */
> +		if (io_opt <=3D fs_info->sectorsize)
> +			io_opt =3D queue_max_sectors(queue) << SECTOR_SHIFT;

If we have a device reporting 8K optimal IO size, then the low=20
performance you hit would still be there.

I would prefer 64K (BTRFS_MAX_BLOCKSIZE or BTRFS_STRIPE_LEN) as the=20
threshold.

Otherwise looks good to me.

Thanks,
Qu

>   		writeback_bio_size =3D max(writeback_bio_size, io_opt);
>   	}
>   	mutex_unlock(&fs_devices->device_list_mutex);
>=20
> base-commit: e662aa1b78fdb0fe0e664dd1692c75f1525565e8

