Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797277472;
	b=qtSQtf2Y29k3CjgtNV64R7vxbWxJpmzHKXGP60jKaTkUJsK8h7jU9g9gzClTRAk5unVU
	 rzLlXfqHd7dBwzfv5w1KmlVp6/foatDPW4OUmQivKqvHYIRJORfOKRq+DuHRnLwqS0MFF
	 K+BCSXzcUehS+Wp6DZEbld/fYnruRFZRL3lqqgUs9uy9Rc8M6LZq9DXxaBCnGS3WgVZB+
	 xPQIAdLJH/l6EErzT9KIw2zPX2L7AeWUzG9Afr8V/EWsSlqV9Q9hHEg2vQ1DeTJ2FeaGi
	 smCZtPUpB+4zrPbGm0CsEwcs5rHqbmU6mQPPDMzfF4Pj0R/ouAOuxH9fiKrfp7dyR4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797277472;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=7mf2ohl/OIPVnlagwG90KLNvWj0vfLh9gy4Z3s9jlkk=;
	b=OmjyDTQlVHriHDD8XZXGHwft7QyOmX8B4q9WRA9xh/JrG9L/4l0oqU3r1M87krkwIDEc
	 uTt50OcFTR+PO6Hc2QCUj5KkVFtWVVrUrViLpQJiWuvKyKCQna2SYWWSA0XnuLzZCKdVZ
	 4r9unoI1DhiQ1sliRe/gYQ1O7d8p/a/pgeWdNJfALyRIpt873A76E3GqeTBXbY1dbgFpc
	 M1Jmaq0YV2bcK520lBaXiskw8MwzqnJxuShziQCKjzcNtbyMgN7l1wK0OvkuOwze2V80P
	 LjTTpdmgekdH8z4dLs5ctcgsmSVifoigfTKDZLGuCOuspOpoBYURiNPo0OdfWKtuvQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.com;
	spf=pass smtp.mailfrom=gmx.com;
	dkim=pass header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=W7KQI9rc;
	arc=none smtp.remote-ip=212.227.17.22
Received: from mout.gmx.net (mout.gmx.net [212.227.17.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B585606A331
	for <linux-btrfs@vger.kernel.org>; Mon, 14 Dec 2026 19:44:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B585606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=W7KQI9rc
DKIM2-Signature:  i=1; m=1; t=1797277467;
 mf=PHF1d2VucnVvLmJ0cmZzQGdteC5jb20+;
 rt=PGxpbnV4LWJ0cmZzQHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.com;
 s=s31663417:rsa-sha256:B13Oo7dWifOHJXS0kztrsW7RE7AC
   GjXmKVwF7ojVSrIFT2HVz9Gvnr0OITHAc6j838Fssft6Hrs6ge2kueUhQOW+AnArTz9evrBZIaU
   Q2F8M5WPNIceg2Gp02KDXQL/RXnpSDLnKlNzLdIj0GdDfVX8gmLzHmWJbhUrTGhU5nBbNBz0xbg
   u8Ac884GqwPd7pxBqkIJtvSqwdombr7kilXlAvYEtiP0mLraSEE5M4o8pKjzr9iyE7fNbVM+1q8
   PjbRh8xDkZswVbWMI9lx3cUtgsQ0fdsrxwjPtjtJksxGASACTKkKhAT9QJnMZc337haKmAuAwwN
   ixKGAoNCirRdrg==;
Message-Instance:  m=1;
 h=sha256:
   YLXIo6xY8mbsu2dMClMpQiuQbF5kg1AdbZt6Vp1wdGI=:
   mIPebynNmPMQTPHv8Xhd82OzsNe75voTlupDovlrh/E=,
  sha512:
   Ht3fOs4rg+RlH7WUPA1h4TFAAcp4Wb8zn3J2N36u2F0v/WT/M7cGtgjj7ZSgQxfTarUp3ggikjy/iwE8va8FWQ==:
   AS7GMFEgT3q8pUZHSd5j+xGHWuLCcdoBbZSYISyb8anxXsnlrHQh26KaDKjeCPcWNtjRxpDWHYQvk2S2c0poFw==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.com;
	s=s31663417; t=1797277467; x=1797882267; i=quwenruo.btrfs@gmx.com;
	bh=7mf2ohl/OIPVnlagwG90KLNvWj0vfLh9gy4Z3s9jlkk=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=W7KQI9rcQIM7FvCu38ObWWc9Sc5Cn1P9por0QFsVLBCLfq2edklfvExIG2bZ/ros
	 VqZ57baZs/2BcOoB4wLPknR5Xg1kU1rcqOUMZumT2ypii06+dAfUmnrhL2XgNx+pF
	 hGXhUEV4QTLqYICIJGjNmpGlRNMwbR0rZRpHiB1CAXQTFnwtM78mCPnV2ZqJEsvyu
	 casUktqw2ZWbWDb/qTqaEFhUuMpurx2/WmOhY2lQ80lVMLChHYzKjLu+zZj9Gqq7a
	 E24dr6aVWfHSP8LlBP9X7usZIFR3Kw+P6mu6Tzx35YRGgc5MC4+4P4NhaGfdVHHA+
	 LCLUyqAGw5ox/9jKPg==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.174]) with ESMTPSA (Nemesis) id 1MhD2Y-1yHUb21MY6-00eHlx; Mon, 14
 Dec 2026 20:44:26 +0100
Message-ID: <8b331e0b-be1e-4ad7-8712-eb82d4798e8b@gmx.com>
Date: Tue, 15 Dec 2026 06:14:23 +1030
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
Subject: Re: [PATCH v2] btrfs: handle disabled qgroup mode in in
 qgroup_mode_show()
To: fdmanana@kernel.org, linux-btrfs@vger.kernel.org
References: <5a23ece9a24afebc3f1bd4daa65811f59a7665f1.1797250058.git.fdmanana@suse.com>
 <5b21ae3704e45446c7edfd43d4ae00177bae0371.1797251017.git.fdmanana@suse.com>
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
In-Reply-To: <5b21ae3704e45446c7edfd43d4ae00177bae0371.1797251017.git.fdmanana@suse.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:PzmcYUbX+bUc6K4ALpTepbc0ZimRvAdbE8yqE8WpOjrIye6PfUd
 SoObORIk2DheuO4kGBaJJA6h1nCaFZpq/kopNxo/bIv33YefsSjPQVhATxppDPDbDke9Jun
 3Ik0TsjVGpoglw9MIXUwnLPDp2OHwzLEMj+z20aE18X0qNT/Lbv9KP5a5SVDFP4w81JsA+D
 fiAOson3m6N2szA3/9qJQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:4QxBTWxzbnk=;6tth2uh3u2hNIlXaNobAgHDdVu6
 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
 GMwmJhlofZjUZKTauBuxVY1q



=E5=9C=A8 2026/12/14 22:55, fdmanana@kernel.org =E5=86=99=E9=81=93:
> From: Filipe Manana <fdmanana@suse.com>
>=20
> In qgroup_mode_show(), triggered when reading the sysfs file
> /sys/fs/btrfs/<uuid>/qgroups/mode, we take the fs_info->qgroup_lock
> spinlock and then assert that qgroups are enabled (that fs_info->flags
> has BTRFS_FS_QUOTA_ENABLED set). This assertion can be triggered during
> a time window when qgroups are being enabled, as reported by Sashiko:
>=20
>    CPU 0                               CPU 1
>    -----                               -----
>    btrfs_quota_enable()
>      btrfs_sysfs_add_qgroups();
>      mutex_unlock(qgroup_ioctl_lock);
>=20
>                                        qgroup_mode_show()
>                                          spin_lock(&fs_info->qgroup_lock=
);
>                                          ASSERT(btrfs_qgroup_enabled(fs_=
info));
>                                          // BUG: flag not yet set
>                                          spin_unlock(&fs_info->qgroup_lo=
ck);
>=20
>      spin_lock(&fs_info->qgroup_lock);
>      set_bit(BTRFS_FS_QUOTA_ENABLED,
>              &fs_info->flags);
>      spin_unlock(&fs_info->qgroup_lock);
>=20
> It can also be triggered while disabling quotas or while mounting a
> filesystem:
>=20
> 1) During btrfs_quota_disable(), BTRFS_FS_QUOTA_ENABLED is cleared
>     before waiting for rescan completion, flushing reservations, and
>     starting a transaction, while btrfs_sysfs_del_qgroups() is only
>     called later in btrfs_free_qgroup_config().
>=20
> 2) When mounting a filesystem we go to btrfs_read_qgroup_config(), which
>     early on calls btrfs_sysfs_add_qgroups(), creating the qgroups/mode
>     sysfs file and then much later, at the end of the function, we set
>     BTRFS_FS_QUOTA_ENABLED in fs_info->flags.
>=20
> So we have 3 similar time windows when the sysfs qgroups/mode file exist=
s
> but BTRFS_FS_QUOTA_ENABLED() is not set, triggered an assertion failure
> if someone reads the sysfs file. An assertion is affectively a BUG_ON(),
> triggering a crash, and assertions are enabled by default for some distr=
os
> like SUSE SLE (CONFIG_BTRFS_ASSERT=3Dy).
>=20
> Instead of reorganizing the creation and deletion of sysfs qgroup files,
> fix this instead by handling not enabled qgroups in qgroup_mode_show(),
> making it print the string "disabled" if BTRFS_FS_QUOTA_ENABLED is not
> set.
>=20
> Link: https://sashiko.dev/#/bug/linux-c2e4f31c-fb82-4b3f-b4c0-23323f4760=
f8
> Fixes: 0182764a21b2 ("btrfs: sysfs: expose quota mode via sysfs")
> Signed-off-by: Filipe Manana <fdmanana@suse.com>

Reviewed-by: Qu Wenruo <wqu@suse.com>

Thanks,
Qu

> ---
>=20
> V2: Correct the Fixes tag with the right commit.
>=20
>   fs/btrfs/sysfs.c | 14 +++++++++-----
>   1 file changed, 9 insertions(+), 5 deletions(-)
>=20
> diff --git a/fs/btrfs/sysfs.c b/fs/btrfs/sysfs.c
> index 3e90e7858d3f..6903eb6b37a4 100644
> --- a/fs/btrfs/sysfs.c
> +++ b/fs/btrfs/sysfs.c
> @@ -2280,23 +2280,27 @@ static ssize_t qgroup_mode_show(struct kobject *=
qgroups_kobj,
>   				char *buf)
>   {
>   	struct btrfs_fs_info *fs_info =3D to_fs_info(qgroups_kobj->parent);
> +	enum btrfs_qgroup_mode mode;
>   	ssize_t ret =3D 0;
>  =20
>   	spin_lock(&fs_info->qgroup_lock);
> -	ASSERT(btrfs_qgroup_enabled(fs_info));
> -	switch (btrfs_qgroup_mode(fs_info)) {
> +	mode =3D btrfs_qgroup_mode(fs_info);
> +	spin_unlock(&fs_info->qgroup_lock);
> +
> +	switch (mode) {
>   	case BTRFS_QGROUP_MODE_FULL:
>   		ret =3D sysfs_emit(buf, "qgroup\n");
>   		break;
>   	case BTRFS_QGROUP_MODE_SIMPLE:
>   		ret =3D sysfs_emit(buf, "squota\n");
>   		break;
> +	case BTRFS_QGROUP_MODE_DISABLED:
> +		ret =3D sysfs_emit(buf, "disabled\n");
> +		break;
>   	default:
> -		btrfs_warn(fs_info, "unexpected qgroup mode %d\n",
> -			   btrfs_qgroup_mode(fs_info));
> +		btrfs_warn(fs_info, "unexpected qgroup mode %d\n", mode);
>   		break;
>   	}
> -	spin_unlock(&fs_info->qgroup_lock);
>  =20
>   	return ret;
>   }

