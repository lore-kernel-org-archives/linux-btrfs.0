Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796565708;
	b=GgZk8ZHDFNignRvTKanT0SpV42hjmdJcO6abUq/YaU8UNQ7d7TQIRDF0W4KZDEhTW6zs
	 0Mmql1VAMPCTKfQhXwxj5Ufj6hCoaOqAtcLrF1xGsJQ/FBdm8CqO3OXMPZg2B4Rkulj6O
	 pvu+vgpDmCXsz9sZWBg+AUaRkOVBq7ZJ5muUi7xx33nOXScuEuUFEQDYfFNQAapYlERzi
	 +h2G0ggktu3Rv9qMHb5tJ/DuHCzk8iomX2gqRlxad90YSIXwMitXUWUcMFrknDVVfXuqE
	 mNV42NpuC6kG8bXanPQLwhcTUqsK694AL7YkSnwkexoZglepcRSrG+oyCgUgGErfJEQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796565708;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=wte0mkcuBH02bIFbZZTQX3ZWB6VW7tw/1FJQLJzn3ig=;
	b=ZatXLXG31nTsxDBg4Ms4aUh+258CxkJ3njWeBnvyto6PaNfMNPq3/n6/BdVZqda+6D25
	 zqzNrQ25DNxmGVQWv4s6/KzptzD9ABOWFDbOT6lMWe73AkZ1naF5WvX7ThCzge7qm7SRk
	 UhLTcTkY0reC6A3IPe5SRVKMKyAoKkyTWPuEJtMCs3UmhWigihWIpn1VaipqT836dzWKp
	 5mqOEKW5UI/WGNCxoMINuC6ymLdxQ422QSSMhu7uTur4RNzp1QPDofvgKgzXtHFVx9ZZT
	 WMUlyVGzA9Azvstq13xbWX/acnSNSKjLC8Z4b25FsJra9HsgC10E6u4TH6cF+2Ruuyw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=roVMesne;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 849E2606A322
	for <linux-btrfs@vger.kernel.org>; Sun,  6 Dec 2026 14:01:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 849E2606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=roVMesne
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6ba380cd8dbso3042104a12.3
        for <linux-btrfs@vger.kernel.org>; Sun, 06 Dec 2026 06:01:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796565707; cv=none;
        d=google.com; s=arc-20260327;
        b=QYCwWraV2XHeG4PQahhxFJ5W0WRMiBqMBKFiMFN9RyN92/tOpUaWVD5lxr67jdgsUG
         kw75Lo6oQdaWRxsQXOrv/4YGEfRVlymkvhwKGi+7hIANIWwieo5Hv+dPeT2LIbGzAapv
         Z1p99E+/+O5uUvqlt/HQB8ojxOa8a/khrbVfsSn1bEqdYfGB6ovyDt2c9+zuSaoVM7S6
         jxjauRI2aw4MC+ByI4g6yvDpFx6hrMHe5/V3RJ4fIs6WiGFqOp9dOGA/rlwOGyHpyH9i
         uamXFYiGX2tiW/FiXUApdkibrFsJ+AhP2ujJp+98b4VzoMOyyuHqYsG5zO6G67u1w07n
         FXOA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=wte0mkcuBH02bIFbZZTQX3ZWB6VW7tw/1FJQLJzn3ig=;
        fh=VWmo0sLVTdUVA3Jpl5hzUqCqnJzqRh9GO8qbZbiplZc=;
        b=CYOzATB+UOu9yrObSbycdYy2z9EhLL21UNaSZIrxKMm7W7npkfvY6ARKATkqJWIKPU
         zEfRB3kGNM3nKjFnryQiBeo4g6+A/ANGvZq1iEpjpax+uv+y0LnGbZGybmyTnobCpIuW
         qloKwFEOe1w/ikOQgZbITsO9dQsxBsZ3BVM2IeQkCXUifbPgR/mCpIR7bp/kHxKrmCYF
         R6O71PzE5aORFdgK6az8gmEAsnhSqxfsyDNF/fvvncqkoBHlsytNE+0/082Hw+IgFtRV
         9xz7plZoJ85hzzt3KKuOGr45w2kBgGKz4U/Dm52wi9hNYoAEC4MsBkDHxXrg+ffbCLRr
         FBcQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796565707; x=1797170507; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wte0mkcuBH02bIFbZZTQX3ZWB6VW7tw/1FJQLJzn3ig=;
        b=roVMesneyWVyYn5RFnf8dJ1jjqwbzM64eJjwHAxbgiFvzWA/DN7/OFA2IjusGqYZNX
         lmSWuuriFo0nt5B5YjN437uVIRpKKzYp+kOolONJAc7lortaikPCo9Aea21IB1YUMNmi
         x/BR5nns6K80KYSNEsz6kSpshRhRu2QCJf1xoqVVyk0prfD38Sm3dbHf3HY/u8Ge5BCs
         nnDVL08YlXRIMUvkaO42pGVaFYt3VFOvyzcBIJvnlHfZ1kxmh+0k5y55Gw7R63GnIQ+J
         Jaz84J/sb/KFgTJ7G+RSL2W0KZLRRRpJygRrjfpkGWYz9FB63PRPzKpE/NB1JXsAjlHr
         7zpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796565707; x=1797170507;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wte0mkcuBH02bIFbZZTQX3ZWB6VW7tw/1FJQLJzn3ig=;
        b=hOWO4Poj4rKdrmrek7E/kZZnW29NiKlVlB4YH6D1BzfI+r4WwITnuLUHrAdNwPebtT
         WsZ1bvFTFL3CsbDIh6XIXkAmS6DrReCchFfMi7l6ifmSH0nwSTGC24ierF2BmfMcylUB
         zcWYM5MXbT9zkexflYw1DLAz36Lquhza0oTv8bcmD4vCytbvV3eW8I4VO2np6TlEtvBt
         fYgEh4Wo8Ak3/lntfKm6OWxoXDr6urxb56jU9R1EMWkvtC4xB+TY/6r9WWxx38XZTQSo
         rBO55o7R8+zIv/bwgh5rcZaAGrpq/OVVXYpFXl+jxgRJlSCZPyGuP1jibmnwvHx+Ul7A
         cPXA==
X-Forwarded-Encrypted: i=1; AL+hErFqlVIgWrk3Bt76a46utz7bT3uYQlgCI+T1A8nXwOKrlkALeRy5/4Uy7f4aY/XdJ7wcmJn77xbVZYd5TQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFKFOhqNAWo4xXNOEyTxiluzAwe8JWusCif3SsZNdCK4mgeYwQm
	5Ek8o5VY8POx5hHjQZ8yPvdj7Nif+eHnAjKVoPMgdgZ1IHLPBrO7Qa2LqpWOARqdTgx0H5NZrxm
	6WpGwsQGzaqk8xJit/Mttye5jrgxjLYs=
X-Gm-Gg: AZFdTZcfTj1Wp35ltpUFetAgPQETfQkJkTPUrZXLfIpmx2RnNIOZJlJu/9vVhAB0ERQ
	7i95p7e/NZ6iMiJvwTSPbK0huYLgwWf/Ii0NLWBE3V+qcK4lnbExzyquJNmCLPHGyjRx5SkhtuT
	5Tlm3kzOEFPqf0xeWC3AV44HYB7mzQVMHYX5gMpJICGA6Edwz9r1CIizfFL8PsRA8HxGdZMU9+U
	ItS8GdjZqxSwC20hYXmwJHlKQZM3l1kMB3dZAqKkSbUda1ifPPlw1Nmu+10UKaPP1jmiV+ozzNJ
	gXuKQGlV4GOSwFCrLtOyVT71TgMRHiTaeJGKNWbBoWPNdcum4St8FUqfFgNkufoRCG5iQ+KTZlN
	q/d1LRCfoyVetBoia2/KHILDq/6+vtgxQwBr/vkAQbGNoJcTdOR/diEPWAXDZuKfBiKBubQ==
X-Received: by 2002:a05:6402:c9e3:b0:6ba:1347:5cf with SMTP id
 4fb4d7f45d1cf-6bcc04e40d0mr4036749a12.2.1796565706404; Sun, 06 Dec 2026
 06:01:46 -0800 (PST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205142411.164484-1-koray.fra@gmail.com>
In-Reply-To: <20261205142411.164484-1-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 6 Dec 2026 15:01:34 +0100
X-Gm-Features: Aa3M54pdln4fXHGCNuYtIh-TI7H5K5JZKuVaPaiH-cWsxxLycjNIL0G3OkftpwQ
Message-ID: <CAOQ4uxjZwCwy+01wVG6M_zStJdqva1NXkePMVkknzzN8h4tWxA@mail.gmail.com>
Subject: Re: [PATCH v5 00/12] Add f*_xflags_{rw,ro}_mask flags to the fileattr API
To: koraynilay <koray.fra@gmail.com>
Cc: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
	Jonathan Corbet <corbet@lwn.net>, Eric Biggers <ebiggers@kernel.org>, 
	"Theodore Y . Ts'o" <tytso@mit.edu>, Jaegeuk Kim <jaegeuk@kernel.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, Jan Kara <jack@suse.cz>, 
	Alexander Aring <alex.aring@gmail.com>, "Darrick J . Wong" <djwong@kernel.org>, 
	Andrey Albershteyn <aalbersh@kernel.org>, Miklos Szeredi <miklos@szeredi.hu>, =?UTF-8?Q?Pali_Roh=C3=A1r?= <pali@kernel.org>, 
	Lauri Gates <lauri.gates@gmail.com>, Christoph Hellwig <hch@infradead.org>, Dave Chinner <dgc@kernel.org>, 
	linux-btrfs@vger.kernel.org, linux-xfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	ntfs@lists.linux.dev, linux-nfs@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-unionfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 3:24=E2=80=AFPM koraynilay <koray.fra@gmail.com> wro=
te:
>
> This is a follow up patch series stemmed from [1] and [2], splitting the
> _mask change for the fileattr API into its own separate patch series.
>
> The series extends the fileattr API with xflags masks by introducing:
> - fa_xflags_{rw,ro}_mask fields to struct file_attr
> - fsx_xflags_{rw,ro}_mask fields and has_masks / use_masks / get_only_mas=
ks
>   selectors to struct file_kattr
> - AT_FILEATTR_MASKS at_flag for file_[gs]etattr()
>
> These masks have the following semantics:
> - rw_mask:
>   * for filesystems: advertise which xflags they support changing
>   * for userspace: specify which xflags it wants to modify
> - ro_mask:
>   * for filesystems: advertise which xflags they support only reading
>   * for userspace: ignored
>
> This allows userspace to not have to do a RMW cycle when using the
> file_[gs]etattr() syscalls, avoiding possible race conditions and
> simplifying their usage.
>
> The series also introduces the missing FS_XFLAG_PROJID flag so that
> programs like chattr can leverage the new mask API. FS_XFLAG_PROJID is
> kept out of the legacy FSX_FSXATTR_MASK and defined as part of the new
> FSX_FILEATTR_MASK group of xflags that will be used moving forward for
> any new xflag (like the one proposed in [2]).
>
> In addition, FS_XFLAG_COMPR and FS_XFLAG_ENCRYPT are added (as
> FS_COMPR_FL and FS_ENCRYPT_FL counterparts) for fs/ntfs, which is
> converted to the new mask API as an example. Old programs will also get
> these new flags, which should be fine since xflags were made to be
> expandable.
>
> Documentation/filesystems/fileattr.rst explains how this API can be used
> by both userspace and filesystems along with the various semantics (it
> doesn't go into *too much* detail though, since that would mean writing
> the code itself). The rendered page can be found at [4].
>
> Please also check the specific patch comments.
>
> The series has been tested with custom xfstests [3] (generic/816-835,
> xfs/611, xfs/673) across NTFS, ext4 (project quotas), XFS (project
> quotas and extent size hints), Btrfs, and F2FS.
> Note: these tests were written by gemini and not manually checked,
> before sending them upstream (if needed) I'll have to review/rewrite
> them manually.

v5 has "conditional RVB" from me on all the patches.

Good job!

I think that for v6 it would be good to upgrade this statement and take
responsibility for the correctness of the test coverage.

Fully reviewed, fully tested series is a good candidate for merging.

But also an invitation for more reviewers that arrive late to the party ;)

>
> IMPORTANT NOTE: there are quite a few bugs with overlayfs
> (generic/832-835 above) when using a masks filesystem, I haven't
> investigated them deeply yet since I would first need to understand a
> lot more how overlayfs works, but the robot's report is in [5].
>

This comment is (hopefully) stale?

Thanks,
Amir.

> To help me develop this patch series I used Gemini 4 Hydrogen/Neon in
> antigravity-cli to audit the code, find edge-cases, propose possible
> fixes, develop and run the tests above and help with
> comments/language/style.

Thank you for disclosing that.

On a personal note, since it's hard for people reading that to know,
I would like to say that your work on this series has been an example
of good use of AI tools, with plenty of supervision and personal judgement.

For fairness, in my review of this series I used AI tools to help me find b=
ugs,
check bistability and suggest code and wording for some of my comments.

Thanks,
Amir.
