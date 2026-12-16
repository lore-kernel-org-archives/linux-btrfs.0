Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416029;
	b=t2pDAMP6hHnsLjo8gBz9O6k2W+W7Ys7yrbhCUj49npMVa9pCzruk1yQ33L+q6Fv9jQDc
	 xTwjhK02jAzH2YVlx9yP3AKP/fv77lFoHoyFwaqj4Ab+nex7JesUF7hyZWh4I1yVoBwJa
	 DdDpQyo1yXLdIVatuE4AUwtnPQxB1f6vpkpbhuc+v5DSPg07Sg4da172B8rRwNIiWXB5t
	 N9hHFibdlwKtf/dBdRXSL+S5KUtdmJp3ABIBmv7T2sJwDh8/g5g8plCL9bRyaDKL/LpTi
	 1vYePDuCG4LCiUC3HoCBVVLQAb8/YYoM7eZ8xfRYaGsfpd295lqWJTYfv9vfh04AR2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416029;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=Jogmh3bqOVuyl1xLGFKnpoLeiAKyhEiNQOShBPN4GLI=;
	b=GkiwyraEge7MSZaqGUg6U9l1SehRnFcQE+D6m1UUwmUpn0Jomh43mmcxDwl2+bLl7Chp
	 pDl48lfMHmV2YX124jFUHjOI+zbPqcw7CGvCVwp9Uij/fIcBFmfeRcpAnw02eiK/oZ9u4
	 kmmJpLV+efwr9t/xpeAPfcvSKdgakVUxXfZ3nzXqKv/Ja2f6aneUNTJ1zaicoDQSuHWdm
	 Fo6TT8ja7ynygVxpNuMyp3e1W1/aEnqumUEaZc+MuXaoe2rBZuIaRo7G/k3/OuNh3mHcE
	 FmePpYdwTy0T15h+Hldml6fiNs2g5REzx22Zo6LA/VdJniNrGwJSEC/s6G5GXDskQFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.com;
	spf=pass smtp.mailfrom=gmx.com;
	dkim=pass header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=dZ4p09xL;
	arc=none smtp.remote-ip=212.227.17.21
Received: from mout.gmx.net (mout.gmx.net [212.227.17.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98887606A331
	for <linux-btrfs@vger.kernel.org>; Wed, 16 Dec 2026 10:13:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98887606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=dZ4p09xL
DKIM2-Signature:  i=1; m=1; t=1797416026;
 mf=PHF1d2VucnVvLmJ0cmZzQGdteC5jb20+;
 rt=PGxpbnV4LWJ0cmZzQHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.com;
 s=s31663417:rsa-sha256:KWE04abtKGBOPO8S8ftdHppF71N3
   T+Q/aHEqwxziEEojz0MjLVym2xGlT8ZYLc1JjfM92imhJbwDayBwqmCPmSynV3SGoiWy5SOkyC4
   HRHPg8SqfA4vurN6KaWZVxsWX9xLEF2IIpQHUR0cAm5BycoRSBNDH72lVN1dDDaghZE3FuXGz5p
   L2gTXFsfeYthXb3J5X1JmG8ewxKdClNliiDfOx+h9QusKwRwUUMMHI8hEGUry5ULP73boU3aWrt
   qi6UqTNzv9hjlTy48O/umykps4b+uUO56/85Of+WfYc1gXwj9Wax4aSX5OlQmL1tnIvwGkrpOiX
   FIayg0ezWj6wRw==;
Message-Instance:  m=1;
 h=sha256:
   aYYv80zB3Q83vGSG/F6P01M8yYjis8NTWCY7F9gujK8=:
   oXb3YBrp/eVIZWEWjtTEETB04xFt2vhClihh+hhRHD4=,
  sha512:
   I+76D1odaDwdg6kayY3eAsUrwOMYE4WTY83VYeLtp/d6HEEZiUQHKouhMPPRPQ/Mv03GIH2KqLMBiWFZ8Gay3g==:
   PGVYo6AvsBFJcBRBPKDW5Z3i3pVS6DU2L7jBlXun/suiyLRryijT5Kott3wMlJG9PDehjRKQDJ5edTIC+sU3XQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.com;
	s=s31663417; t=1797416026; x=1798020826; i=quwenruo.btrfs@gmx.com;
	bh=Jogmh3bqOVuyl1xLGFKnpoLeiAKyhEiNQOShBPN4GLI=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=dZ4p09xLuscAD7yO2zlsUIBA3SRCaoRlhg6M5ABt5ADEkrUd7J4ervXhi7N1bMf8
	 fylr0pzhfjhRoKcVihS6LvobciPRhzHvzhrGga8LFovP2p3Fr3rdr0tD2ThKU1n8W
	 Vb9KWwQUhs11l33v6+azp8A6FXU0K8a3yvoUQi5eXUF0X144kw9DpoLAFr2rMcPx1
	 Vfwa+KAWBfC9grIWEQ+eqzfbleyWVqfqL5kpcQ+ZWzcK9PS38d1kwwfkKqeH2FD7X
	 s+PeKS8sIMfVkXP9+EuNfFcl6IUbQM2y5LK0lOb4BxeTv+SG4nWQmbz6BK7Kw2DDj
	 fGQbvIqGomjA/cXInA==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.174]) with ESMTPSA (Nemesis) id 1N6sn1-1yTFqQ1YhL-00xbQ2; Wed, 16
 Dec 2026 11:13:46 +0100
Message-ID: <0afc0e28-7e91-45e6-a4df-4e2b60683d5d@gmx.com>
Date: Wed, 16 Dec 2026 20:43:41 +1030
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
Subject: Re: [PATCH v2] btrfs: don't use an optimal I/O size below 64K as the
 writeback bio size
To: Umut Ulas Aydin <uaydin@amazon.de>, linux-btrfs@vger.kernel.org
Cc: Qu Wenruo <wqu@suse.com>, David Sterba <dsterba@suse.com>,
 Chris Mason <mason@kernel.org>, Filipe Manana <fdmanana@suse.com>,
 Jan Kara <jack@suse.cz>
References: <2dc4934a-101e-4253-bb16-81a25797806b@gmx.com>
 <20261216094851.283976-1-uaydin@amazon.de>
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
In-Reply-To: <20261216094851.283976-1-uaydin@amazon.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:4MhnMDeumyUt8zBWlxH45UxVfg3JbCTOLCIaG11AkA7dNsVJRc6
 3daltPkNCyAOChCHvnv45s/LOvP32betJZsETC0+A94tVdN555Y0cNqMhP7yDBbLJipFRxT
 4TJrFAByhhzkzFQ73dBXeoxIZbZRlJhdqylwukLnoKXcpGnrSQtrqtkJnOL51hryOYwPHAW
 UmQjnaSKqXMIbX1mc/miw==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:iQTOgL5dYf8=;qqRi1l0SpuIazKU8H8IbgQusz6M
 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
 9Y+5Mg



=E5=9C=A8 2026/12/16 20:18, Umut Ulas Aydin =E5=86=99=E9=81=93:
> btrfs_init_writeback_bio_size() sets the size at which writeback submits
> a data bio to the largest optimal I/O size of the devices, or to the
> maximum request size of a device that reports none. Devices don't agree
> on what the optimal I/O size means. Some report their physical block
> size there. Amazon EBS volumes, for example, have 512 byte logical
> blocks and report an NVMe Namespace Optimal Write Size (NOWS) of 4K, so
> their optimal_io_size is 4096.
>=20
> With a 4K writeback_bio_size, submit_one_block() submits a bio for every
> block. When writeback runs under a plug, as fsync does in
> start_ordered_ops(), the block layer merges them again. Writeback that
> isn't plugged sends every block to the device as its own request.
> sync_file_range(SYNC_FILE_RANGE_WRITE) is such a case, and PostgreSQL
> uses it to start the writeback of its WAL and data files early
> (wal_writer_flush_after, checkpoint_flush_after, backend_flush_after).
> A device that reports 8K, 16K or 32K has the same problem with requests
> of that size.
>=20
> Treat an optimal I/O size below 64K (BTRFS_STRIPE_LEN) as no hint, and
> use the maximum request size, as for a device that reports none. A
> device that reports 64K or more keeps it as the writeback bio size.
>=20
> On an 8 GiB gp3 EBS volume (optimal_io_size 4096, max_sectors_kb 256),
> arm64, 64 MiB of overwrites with fio into a 256 MiB file, data write
> requests counted with the block_rq_issue tracepoint:
>=20
>    64K writes, sync_file_range() after each:
>      before:  16368 requests of 4K,    230 writes/s
>      after:    1023 requests of 64K,  8827 writes/s
>=20
>    8K writes, sync_file_range() after every 8 (64K):
>      before:  16368 requests of 4K,   1840 writes/s
>      after:    1023 requests of 64K, 75851 writes/s
>=20
> The numbers are for a NOCOW file; a COW file gave the same requests and
> 230 vs 11010 writes/s. fsync and fdatasync were not affected, their data
> was written as 64K requests before and after.
>=20
> Fixes: d8d89ba2e556 ("btrfs: limit size of bios submitted from writeback=
")
> Signed-off-by: Umut Ulas Aydin <uaydin@amazon.de>

Reviewed-by: Qu Wenruo <wqu@suse.com>

Will push to for-next soon.

Thanks,
Qu

> ---
> Changes in v2:
> - Use 64K (BTRFS_STRIPE_LEN) as the threshold instead of the sector size=
,
>    so devices that report 8K, 16K or 32K are covered too (Qu Wenruo).
>    A device that reports 64K or more is unchanged.
> - Measured again with v2; the request counts are the same as with v1.
>=20
> v1: https://lore.kernel.org/linux-btrfs/20261215190321.3915126-1-uaydin@=
amazon.de/
>=20
>   fs/btrfs/volumes.c | 12 ++++++++++--
>   1 file changed, 10 insertions(+), 2 deletions(-)
>=20
> diff --git a/fs/btrfs/volumes.c b/fs/btrfs/volumes.c
> index e7d3f7dd18a67..b93fba0000c39 100644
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
> +		 * optimal I/O size. A bio size that small is not useful:
> +		 * writeback that isn't plugged would send every few blocks to
> +		 * the device as a separate request. Below 64K, use the
> +		 * maximum request size, as when no hint is given.
> +		 */
> +		if (io_opt < BTRFS_STRIPE_LEN)
> +			io_opt =3D queue_max_sectors(queue) << SECTOR_SHIFT;
>   		writeback_bio_size =3D max(writeback_bio_size, io_opt);
>   	}
>   	mutex_unlock(&fs_devices->device_list_mutex);
>=20
> base-commit: e662aa1b78fdb0fe0e664dd1692c75f1525565e8

