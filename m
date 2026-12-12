Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797089982;
	b=fVczdPBwLeFahEmDS/i2cP6SNC5PAfDJb0HBlCcUNA7isH7NXFD+qa2ZIhffvsWqGUmA
	 KBVS5JVeCT8hToQwRnqc+srz0jbZT7+ncxXJ8mgNkpnmLzhHfAuZKO9zc49WkLgMB99dN
	 s7FAE+5Az1GDk0xpkdHbq9E9tXP4RnUYEURCkkcRCzMIqKJCW0fQzjOEd5dodkgNXq3kP
	 0WvDuJQtHvnVUFcttqIqPipdNSGuhOi8Lo/KSBkN5Q7mJOpnygwrrW44nqenYxlzqIV/J
	 uk6YYvXb6r076PXppWVgEuvnJY2apmSZu+TzCJuUMv7Ob1makz7UHA4eXYoj/VWN8Ew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797089982;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=YeDAUPnKMpZsoOIkj9HAhIKQRBh0NuGvGCyFgnf8y5k=;
	b=5TQi/bru7uY/T9W8xDxXmf5dBpYXADe2u29IWqXpqtXMkmOuhtXFh8eDumMtfpOx8xqh
	 PummKJ6pI6Q76Ut2tt8OC2PNm6lUMvFS3MMQ2/+Napr1ahnUrxqqZgaB8fKABwfmR3rLi
	 ejoO1n0XZCvBiHqlU4xLGlLOtsHckThVPBcZ3eCv2fuRhtB1Alm3MHf9K+nulH9R5K8IA
	 mIcJ10NQi47LB9Ji3U9qNT3ZpxWlSihRi/vt3JObHcv/ioZLauoCxu1xnXxo8g+3M83ft
	 g4IOztvuTVffcHdRw3Oaokiuy31dNxw6AGLyruY2Lf+G8hGITuvIA7dq5epLsLRyuYw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=osxtUmCa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B453C606A335
	for <linux-btrfs@vger.kernel.org>; Sat, 12 Dec 2026 15:39:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B453C606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=osxtUmCa
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6bc48670259so2112540a12.0
        for <linux-btrfs@vger.kernel.org>; Sat, 12 Dec 2026 07:39:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797089980; cv=none;
        d=google.com; s=arc-20260327;
        b=LTT+4sgCcNxNFWg31rv2GBdY87oHt+81i/W5ZLk4AnMwXm4NOzyNNZzAE/PceP+xUe
         GLPmfZ2pUo1BogySgvH3AeMxkXhYq5TvLleZuWs2ZFMerylAb8dtHI6its+L7/76/mNO
         pzoru2UZLtTj2SS0skCQN4cowbhRe81rTkYphLry+xCFhSBnXjqRN6q0nGLJ+E4mPby8
         lXqamHjzRkcs1CQGhWdJ1nbAjiNDy3qGgb91Hpit5mmRWeyWBUBE76E5Me7YDMqUU+dK
         1s9r5NIHGbsOARGvQPqlcPRv0+q2px68bsvEvytJEXsH3PnH8WjwyQz3lu2YMW0XgYt7
         UP3w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=YeDAUPnKMpZsoOIkj9HAhIKQRBh0NuGvGCyFgnf8y5k=;
        fh=QoPKUWAiZc0DSFzACWBjuVEHJ6z5Y0S+VqunKSZdnac=;
        b=kcngbDSJxXdxaIUEU4vEdsSzynGbbhzoIW+UXva4yR4tGIXHzJ09jfXd2r8/uI0sut
         QoY/1cPCoSFwuap3tqHdQDppMHXDXqBhOor5ctuA+36g/TVkLjYWMZPJBOlsJLkgt0Ib
         0nDU3fdUAc519pGSDmjD30RR/KQ2CV248KdAMYz6dbEHB0ujnTWuW6cwSbFrbCXIOkZj
         2lgimbSeSXwNQMwlaq6ObP6Ifb5oTumzZWuQkO+3SGDZkLJPtvby/p6F8vtKRl1+Gf6c
         bixArZcLtxtFyByoTy+MVBbdAJQr/SWlNATcLLAycld+5jtBUTzW6g3k1tXSKgGZzOJ+
         QYfw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797089980; x=1797694780; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YeDAUPnKMpZsoOIkj9HAhIKQRBh0NuGvGCyFgnf8y5k=;
        b=osxtUmCacBF7j5C1iX395DDrsb1tAMDlfBf1o6Q9AYTzTURfVo34j7CJHtvReAZvTI
         jDuTAEqbMt7cvD00R/Jx2gewGrHi6ZRJj2aU/wkuZApjasfBJWzLR4mC5kXfeNYNCX9P
         4pxkduzOqn4vIeV4UaRuxti3pXibp0c6serTaxGtrRc4hdOszaPgXYgxLLCQIKRclAiW
         aJvrByI/y3sX8LPhje4/mikOM1cl5DNmq7IxI+RCOfEDs96VApSjrs9a+IAbaAMU0QGU
         g9Nh7w/fPrxZsXOC0p/+R+nULYq2yhgmWvqRZCG6T6zL4fB+MgxGUG4MZrFCBH5rSv2u
         4fFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797089980; x=1797694780;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YeDAUPnKMpZsoOIkj9HAhIKQRBh0NuGvGCyFgnf8y5k=;
        b=n4kzr42dEJusvtHXz40DmjEsCPyP3mgpr/mxRdIbcd/BQ3BR0ilfhn7r5GgGzXJPjc
         xnPUrUyvTmBwH+7M4b9YqQi2ns1JENMg4cq6nXCj85Ei0391ljyiChvqrTUhg+Zmhxxm
         Rp09oy+iJgpZzkip5ke6rqyMZAMuoDJs3JvIs7mreM/awIg0zkEn4YKolB/hoR01Nnfd
         fkkG6G+RFJQws6Mb1FWVqu+paCpymdqHQk0GwITFmlDaWRCg1dY3eNVORlrdUCeaxyxb
         vvrg3ts6YmKXoW4gn2mNtypDLkXMrn8pkr4Y7VZx8Kzw956dbxgNsThkZbf++hDpzBdf
         hizw==
X-Forwarded-Encrypted: i=1; AL+hErGniz4oqhJvNQt1lxzBkLae0gcmMlDYDyhltb5D0HaPNIsaOUdJGuQo1m4c7W2aAQzJjjgy8Vb8EgBvWg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGgLWKYoJAxiPNoBQYJXOWfjGVTmmtrrBXyNQIs2Ka4BS32GCi5
	5a6FFQn8B2ZJ3r0w42PgOkH1K+8b3gqaylCY4vJc0S2E3bVxDNwI1/swTPKacXB2cwtu7BxN9AG
	/4PZHrOvPeF3Arvr0tq4hTqsnZGYxg0Q=
X-Gm-Gg: AZFdTZf/ai/Hf73NsZ6xY23JnQtrGSzt21DFaGf+KPv2hncSb/fZ9Ir/VfM12cic2Tj
	U1DrLKObwmE5eExeso4aCzsP0I3UmdPn2f3/Z5tAwNzcZx3CW6cbOk2WyXT45aBSMCbDA4q9fcO
	JOwQ7gQxa4FKDgwhoYb8o3VhgaQYqBzZrfiVF2rFdX4SFPNotgbrmM0IRSpymiOdlmkN52A4+P7
	ROVvSnGpQta9UE7nQzhQa1DxVJYdy/0UI382a+DaeJXBS4zQ6QFj+NZyeTnhf9qo/d9pWeNd9lJ
	suV1X+mRszIcMWQdNQuxWSp3bRL2IuXRTxol7v+qwP2r+PyOLNijrqrtfcKWvkNmrZ6uhW5nkjf
	XcrWMfwSeamFYCgP2aPDAYU53tnVl670duS6+Z/ZM0C7w/srYv2ftrQWlknEwW6S5KNtUHQ==
X-Received: by 2002:a05:6402:2403:b0:6c2:ff6c:9377 with SMTP id
 4fb4d7f45d1cf-6c36c194ffcmr868248a12.17.1797089979914; Sat, 12 Dec 2026
 07:39:39 -0800 (PST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209143951.211723-1-koray.fra@gmail.com> <20261209143951.211723-10-koray.fra@gmail.com>
In-Reply-To: <20261209143951.211723-10-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sat, 12 Dec 2026 16:39:28 +0100
X-Gm-Features: Aa3M54qjrbY4kMtXsgksW5Ri0swhuUFuHNuO9fE_0_OODls1EsENC--EpKCVesM
Message-ID: <CAOQ4uxg6H4b9AHLbQ9vRGOxS=E5hR9ciFrp1f7KJRYP4dQ82Ag@mail.gmail.com>
Subject: Re: [PATCH v8 09/12] fs: advertise COMPR/ENCRYPT xflags in file_getattr()
To: koraynilay <koray.fra@gmail.com>
Cc: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
	Paulo Alcantara <pc@manguebit.org>, Jonathan Corbet <corbet@lwn.net>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	Miklos Szeredi <miklos@szeredi.hu>, Eric Biggers <ebiggers@kernel.org>, 
	"Theodore Y . Ts'o" <tytso@mit.edu>, Jaegeuk Kim <jaegeuk@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, Jan Kara <jack@suse.cz>, 
	Alexander Aring <alex.aring@gmail.com>, "Darrick J . Wong" <djwong@kernel.org>, 
	Andrey Albershteyn <aalbersh@kernel.org>, =?UTF-8?Q?Pali_Roh=C3=A1r?= <pali@kernel.org>, 
	Lauri Gates <lauri.gates@gmail.com>, Christoph Hellwig <hch@infradead.org>, Dave Chinner <dgc@kernel.org>, 
	linux-btrfs@vger.kernel.org, linux-xfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	ntfs@lists.linux.dev, linux-nfs@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-unionfs@vger.kernel.org, 
	linux-cifs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 3:40=E2=80=AFPM koraynilay <koray.fra@gmail.com> wro=
te:
>
> Introduce FS_XFLAG_COMPR and FS_XFLAG_ENCRYPT and update
> fileattr_fill_*() helpers so file_getattr() and FS_IOC_FSGETXATTR
> advertise them too, in preparation for upgrading ntfs to the masks
> API ([1] and newer versions).
>
> Since FS_COMPR_FL is read-write only with FS_IOC_SETFLAGS for some
> filesystems, put it in FSX_RDONLY_MASK but not in FSX_COMMON,
> following the FS_XFLAG_CASEFOLD example.
>
> Since FS_ENCRYPT_FL is read-only with both FS_IOC_SETFLAGS and
> FS_IOC_FSSETXATTR/file_setattr(), put it in both FSX_RDONLY_MASK and
> FSX_COMMON, following the FS_XFLAG_VERITY example.
>
> Since during FS_IOC_FSSETXATTR and file_setattr() (with or without masks)
> the VFS strips FS_XFLAG_ENCRYPT and FS_ENCRYPT_FL (because they're in
> FSX_RDONLY_MASK and FS_COMMON_FL), ntfs sees this as a change on already
> encrypted files and rejects the operation. Fix this by checking for
> fa->flags_valid. (This doesn't happen with COMPR because it's preserved
> by not being in COMMON).
>
> Also add FS_XFLAG_COMPR in cifs' cifs_fileattr_get() so it is reported.
>
> Link: https://lore.kernel.org/20261122000856.536902-1-koray.fra@gmail.com=
/ [1]
> Signed-off-by: koraynilay <koray.fra@gmail.com>
> ---
> v7 changes:
> - add FS_XFLAG_COMPR to cifs_fileattr_get();
> - correct commit message for fa->flags ntfs fix.
> - (drop RVB because of these changes)
>
> v6 changes:
> - remove ",ntfs" from title.
>
>  fs/file_attr.c           | 8 ++++++++
>  fs/ntfs/file.c           | 3 ++-
>  fs/smb/client/cifsfs.c   | 4 +++-
>  include/linux/fileattr.h | 9 +++++----
>  include/uapi/linux/fs.h  | 2 ++
>  5 files changed, 20 insertions(+), 6 deletions(-)
>
> diff --git a/fs/file_attr.c b/fs/file_attr.c
> index a56363299b57..42abed47e1ec 100644
> --- a/fs/file_attr.c
> +++ b/fs/file_attr.c
> @@ -39,6 +39,10 @@ void fileattr_fill_xflags(struct file_kattr *fa, u32 x=
flags)
>                 fa->flags |=3D FS_VERITY_FL;
>         if (fa->fsx_xflags & FS_XFLAG_CASEFOLD)
>                 fa->flags |=3D FS_CASEFOLD_FL;
> +       if (fa->fsx_xflags & FS_XFLAG_COMPR)
> +               fa->flags |=3D FS_COMPR_FL;
> +       if (fa->fsx_xflags & FS_XFLAG_ENCRYPT)
> +               fa->flags |=3D FS_ENCRYPT_FL;
>  }
>  EXPORT_SYMBOL(fileattr_fill_xflags);
>
> @@ -71,6 +75,10 @@ void fileattr_fill_flags(struct file_kattr *fa, u32 fl=
ags)
>                 fa->fsx_xflags |=3D FS_XFLAG_VERITY;
>         if (fa->flags & FS_CASEFOLD_FL)
>                 fa->fsx_xflags |=3D FS_XFLAG_CASEFOLD;
> +       if (fa->flags & FS_COMPR_FL)
> +               fa->fsx_xflags |=3D FS_XFLAG_COMPR;
> +       if (fa->flags & FS_ENCRYPT_FL)
> +               fa->fsx_xflags |=3D FS_XFLAG_ENCRYPT;
>  }
>  EXPORT_SYMBOL(fileattr_fill_flags);
>
> diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
> index 50be49f4c913..7882e256133e 100644
> --- a/fs/ntfs/file.c
> +++ b/fs/ntfs/file.c
> @@ -227,7 +227,8 @@ int ntfs_fileattr_set(const struct mnt_idmap *idmap, =
struct dentry *dentry,
>                 readonly |=3D FS_COMPR_FL;
>         if (NInoEncrypted(ni))
>                 readonly |=3D FS_ENCRYPT_FL;
> -       if ((fa->flags ^ readonly) & (FS_COMPR_FL | FS_ENCRYPT_FL))
> +       if (fa->flags_valid &&
> +           ((fa->flags ^ readonly) & (FS_COMPR_FL | FS_ENCRYPT_FL)))
>                 return -EOPNOTSUPP;
>         allowed |=3D readonly;
>

I included this patch in my prep series [1].
After some simplifications of the api, it becomes very simple and boring
as it should be, without any of these hacks.

Thanks,
Amir.

[1] https://github.com/amir73il/linux/commits/fileattr-fixes
