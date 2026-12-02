Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796203196;
	b=j/kRrV5I5gIHkPIscYkM9bSYoFGmMgLuow/MgWQ4omi79P7AfDzLgDlqpaLDqjmJTHz7
	 cqxr+uy1uVuKUcdQv5z/UxhhSbj+T5p8C8LZgRF1jN3ZOK1QlDq1kwn7GbJF60eYFmUEZ
	 zAPclLX36vnSq9b927cOFUf5tKtGJqrO5/20xMLfDyJrmfkhrB8HjYJKFqTaWC1K85W3x
	 f+X46PHVKI2nwfIntKhvl603djQ8tuPPFSiBiliVNgkGosBMA5vXWuFCLcvr+EkmoLvoP
	 04Bk7qFHnhfBqQkbjqYYOzYvFb5DoJTXV9kE7+tjSO1UQ0LFZwmLNDU8FlsW5+H0CUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796203196;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=m0aa5VsJRXT8kt1m83/mzNXTP0k3Y/hEvML+lXORGfg=;
	b=YTHiYfIgbWG/Y3ala7Q3j74YjSFoJ9B69VpjXtetBhkfCpjmr59s1h4Vv48N3ooufhwV
	 jV/bJcykVznlSavt2TndWFUHNI98PIP979DXH5UEptGcRfXXo1DWJcHlYTwWIJStUu4i+
	 sD/XXc+MEp5ZVxXSjN7s9VgXy1tiF73kldCgCm1oAWerw6UrzhAetKVRnvCu3F2fkynp+
	 EyRoJzyH7FyJl6ZJbYTsVJ9g+Jt5NfALwXGtfxFm8mDrgJ6GSIsEOW2KX+3K4KsB6OHhU
	 8iB9RS778eeAY01t+2H5yKEGafnai6yYC1AjqYmSXBNjgsP7IodsGnFPOMNofCe5yGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.com;
	spf=pass smtp.mailfrom=gmx.com;
	dkim=pass header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=uBx5I1tK;
	arc=none smtp.remote-ip=212.227.17.21
Received: from mout.gmx.net (mout.gmx.net [212.227.17.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FCFC606A31A
	for <linux-btrfs@vger.kernel.org>; Wed,  2 Dec 2026 09:19:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FCFC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=uBx5I1tK
DKIM2-Signature:  i=1; m=1; t=1796203193;
 mf=PHF1d2VucnVvLmJ0cmZzQGdteC5jb20+;
 rt=PGxpbnV4LWJ0cmZzQHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.com;
 s=s31663417:rsa-sha256:WimxG2Bj/04ELVEDrkpubg3e+T4Y
   us+apBqYaxhCtoz1cXrKhiJZso7HDPSuYTRiRdSQCrxsBomWwqn9wRLSE3dyL7PNOvsU43BXFCn
   H2FvYZbXkWn3ZUX4+y1wDmyHQEdjCZ7SlY6DndNznU86TRRfvzRPMm26lt1QNvd1vGyg9ByyFgi
   gjiHxUmeHmxPHLt7OnDpeRNXKEBx2eT7nVK6Iuo19KVRKc9OAzteDfEGBc6dW28DbG1b/rpbODf
   26dhLyN4HyRxj5NE8FVUtygnDFjA6oCti2RJB7vmZNySV8vic8JvL79ukcy7uoD6to4Ol1Wqihw
   Z2DFyPUSHidegQ==;
Message-Instance:  m=1;
 h=sha256:
   7Dv6uw4J5gCjIXY4YAQFSkCv6PI+pG0Pob/rjOUFPcU=:
   pQGiM0pt0hc4NdKbk1tASELCQA/hLg2hD6KIZTynKI8=,
  sha512:
   d1PHo3aIsRVVSot5iT/WGYTA/PQFfGmNM0q16LAHrxmFc8pjSw/RfoHZL4P1hB7bb2MqBTujftaU63HAo9147Q==:
   7o+F1dme8eL0zjb4Om4EWdO1D3+wahvuyedLzyNehlL0WWy3+fbS53UVh3c1TNWP3TsnfbYO6dfxZkgyfUmSew==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.com;
	s=s31663417; t=1796203193; x=1796807993; i=quwenruo.btrfs@gmx.com;
	bh=m0aa5VsJRXT8kt1m83/mzNXTP0k3Y/hEvML+lXORGfg=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=uBx5I1tKXw9b8qo3AeOxo0ff78hhvncqxG8TDngYhshB3D+7AINVcjPIcT2iHbcp
	 HVNERffqMso+iES14kv5fnFKxivQSxfUxzvzy+L3aiA5zbG3gAdAfLLAHJ2HCA70+
	 fD+sEOp8Dn5OKnJ5+oNLk0wRNV15EkLS+gVHF2C0papTu0vKkKcvmhzyuvjXy89UZ
	 UP7Bh9dmikG3d0AiD/JOH/wuLLMrBIp9u+q/MgxQVRz5OWX5JaZDZ1mJzYA4ksp5t
	 gm4Ojj+UmpDQlnMRXhRLB8oIoBueT2r+3thvVkG8I0T8HutvXyzIUqBt558FxJrTw
	 ZN//govlDaD8bQHq4w==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.174]) with ESMTPSA (Nemesis) id 1MnJhU-1yFPhc1PYC-00neQ4; Wed, 02
 Dec 2026 10:19:52 +0100
Message-ID: <bd74c829-5b8f-4396-adb0-2ffa70916060@gmx.com>
Date: Wed, 2 Dec 2026 19:49:48 +1030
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
Subject: Re: [PATCH] btrfs: skip the subvol_sem write lock for a no-op
 subvolume flags change
To: karthickkumaran.asv@gmail.com, David Sterba <dsterba@suse.com>,
 Chris Mason <mason@kernel.org>
Cc: linux-btrfs@vger.kernel.org, Boris Burkov <boris@bur.io>,
 Leo Matrins <loemra.dev@gmail.com>
References: <20261202-btrfs-setflags-noop-read-lock-v1-1-9e2152af7219@gmail.com>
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
In-Reply-To: <20261202-btrfs-setflags-noop-read-lock-v1-1-9e2152af7219@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:OMYvSIMaJEOtkeH24zZYnN0X720+Nd75h0g+KwUGg6purUIf/GF
 Kr0Yz0hKSX2R4mrwGJEQFuCuquBxFC7Q2bPICmTva6grDJwS16cYzMY3aJeTGrz4qVxpqAr
 fdSKcPSIrAIf07sFthfDDJcstxVioeeF4T5ID8PUq9HHD8na7KN0L/koyhpyr4urlSAe5YK
 0HRhsmM8h+mOIuv8bIvvA==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:OTVgatouMKg=;NJnzAXK14uyw1EjzRZo074LHYQ4
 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



=E5=9C=A8 2026/12/2 19:30, Karthick Kumaran via B4 Relay =E5=86=99=E9=81=
=93:
> From: Karthick Kumaran <karthickkumaran.asv@gmail.com>
>=20
> BTRFS_IOC_SUBVOL_SETFLAGS takes fs_info->subvol_sem for write and only t=
hen
> checks whether the requested read-only state differs from the current on=
e.
> Subvolume and snapshot creation hold subvol_sem for read for the whole
> operation, which includes flushing delalloc of the snapshot source and
> committing a transaction.  So a request that changes nothing, such as
> clearing the read-only flag of a subvolume that is already writable, has=
 to
> wait for every snapshot creation in progress.  While it waits, new reade=
rs
> queue behind it, so new subvolume and snapshot creations are blocked too=
.
>=20
> Tools that make sure a subvolume is writable before they use it issue su=
ch
> no-op requests routinely, and on hosts that create snapshots all the tim=
e
> they stall for the duration of a transaction commit.
>=20
> Check the flag with subvol_sem held for read first, the same way
> BTRFS_IOC_SUBVOL_GETFLAGS reads it, and return early if there is nothing=
 to
> do.  Otherwise take subvol_sem for write as before.  A read lock can't b=
e
> upgraded and the flag may change in between, so keep the existing check
> under the write lock.  The early return comes after all the existing
> permission and argument checks, so no-op requests fail with the same err=
ors
> as before.
>=20
> Signed-off-by: Karthick Kumaran <karthickkumaran.asv@gmail.com>
> ---
>   fs/btrfs/ioctl.c | 15 ++++++++++++++-
>   1 file changed, 14 insertions(+), 1 deletion(-)
>=20
> diff --git a/fs/btrfs/ioctl.c b/fs/btrfs/ioctl.c
> index 3de41987b5f5..25f791f8fd93 100644
> --- a/fs/btrfs/ioctl.c
> +++ b/fs/btrfs/ioctl.c
> @@ -1376,9 +1376,22 @@ static noinline int btrfs_ioctl_subvol_setflags(s=
truct file *file,
>   		goto out_drop_write;
>   	}
>  =20
> +	/*
> +	 * Subvolume and snapshot creation hold subvol_sem for read for the
> +	 * whole operation, including a transaction commit.  Check for a no-op
> +	 * under the read lock first so that such requests neither wait for
> +	 * creation to finish nor block new creations behind a queued writer.
> +	 */
> +	down_read(&fs_info->subvol_sem);
> +	if (!!(flags & BTRFS_SUBVOL_RDONLY) =3D=3D btrfs_root_readonly(root)) =
{

This means the later check is duplicated.

Furthermore, this makes the code less robust, if in the future we are=20
adding a new flag, this check will easily cause bugs by skipping the new=
=20
flag handling.

I doubt if this the "optimization" is really that important.

> +		up_read(&fs_info->subvol_sem);
> +		goto out_drop_write;
> +	}
> +	up_read(&fs_info->subvol_sem);
> +
>   	down_write(&fs_info->subvol_sem);
>  =20
> -	/* nothing to do */
> +	/* The flag may have changed while subvol_sem was not held, recheck. *=
/
>   	if (!!(flags & BTRFS_SUBVOL_RDONLY) =3D=3D btrfs_root_readonly(root))
>   		goto out_drop_sem;
>  =20
>=20
> ---
> base-commit: 14bf1d1d36414abf5f7f5b8e69a1810617c5f22f
> change-id: 20261202-btrfs-setflags-noop-read-lock-ece18e944d35
>=20
> Best regards,

